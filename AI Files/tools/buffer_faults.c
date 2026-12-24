/* Isolated CPython test fixture. No changes to the nvarray allocator.
 * Delegate to the original allocator except for one matching request
 * by the calling thread. Restore it before propagating any exception. */
#define PY_SSIZE_T_CLEAN
#include <Python.h>

#ifdef Py_GIL_DISABLED
#error This test fixture needs the regular CPython GIL build.
#endif

static PyMemAllocatorEx saved;
static unsigned long owner;
static size_t bytes;
static int denied;
static int active;

static void *observe_malloc(void *ctx, size_t n) {
    if (n == bytes && PyThread_get_thread_ident() == owner && !denied) {
        denied = 1;
        return NULL;
    }
    return saved.malloc(ctx, n);
}

static PyObject *invoke(PyObject *self, PyObject *args) {
    Py_ssize_t target;
    PyObject *function, *positional;
    if (!PyArg_ParseTuple(args, "nOO!:invoke", &target, &function,
                          &PyTuple_Type, &positional)) return NULL;
    if (active || target <= 0) {
        PyErr_SetString(PyExc_ValueError, "invalid fault request");
        return NULL;
    }
    active = 1;
    denied = 0;
    owner = PyThread_get_thread_ident();
    bytes = (size_t)target;
    PyMem_GetAllocator(PYMEM_DOMAIN_MEM, &saved);
    PyMemAllocatorEx delegate = saved;
    delegate.malloc = observe_malloc;
    PyMem_SetAllocator(PYMEM_DOMAIN_MEM, &delegate);
    PyObject *result = PyObject_CallObject(function, positional);
    PyMem_SetAllocator(PYMEM_DOMAIN_MEM, &saved);
    active = 0;
    return result;
}

static PyObject *triggered(PyObject *self, PyObject *unused) {
    return PyBool_FromLong(denied);
}

static PyMethodDef methods[] = {
    {"invoke", invoke, METH_VARARGS, "Deny a single allocation during a synchronous call."},
    {"triggered", triggered, METH_NOARGS, "Report whether a matching allocation was denied."},
    {NULL, NULL, 0, NULL}
};

static struct PyModuleDef module = {
    PyModuleDef_HEAD_INIT, "_buffer_faults", NULL, -1, methods
};

PyMODINIT_FUNC PyInit__buffer_faults(void) {
    return PyModule_Create(&module);
}
