from math import pi

import nvarray as nv

from sdf import X, Z, box, cylinder, rounded_cylinder, sdf3


@sdf3
def knurling():
    """Build the two counter-twisted grooves of the knurled surface."""
    groove = box((1, 1, 4)).rotate(pi / 4).translate(X * 1.6)
    sector = 2 * pi / 24

    def distance_in_sector(radius, angle, z):
        angle = angle % sector
        previous = angle - sector
        first = nv.stack(
            (nv.cos(previous) * radius, nv.sin(previous) * radius, z), axis=1
        )
        second = nv.stack(
            (nv.cos(angle) * radius, nv.sin(angle) * radius, z), axis=1
        )
        return nv.minimum(groove(first), groove(second))

    def distance(points):
        x, y, z = nv.asarray(points).T
        radius = nv.hypot(x, y)
        angle = nv.arctan2(y, x)
        twist = 0.75 * z
        # Rotating about Z shifts the azimuth and preserves the radius.
        return nv.minimum(
            distance_in_sector(radius, angle + twist, z),
            distance_in_sector(radius, angle - twist, z),
        )

    return distance


# main body
f = rounded_cylinder(1, 0.1, 5)

# knurling
f -= knurling().k(0.1)

# central hole
f -= cylinder(0.5).k(0.1)

# vent holes
c = cylinder(0.25).orient(X)
f -= c.translate(Z * -2.5).k(0.1)
f -= c.translate(Z * 2.5).k(0.1)

f.save('knurling.stl', samples=2**26)
