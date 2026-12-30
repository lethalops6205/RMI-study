import numpy as np

# ==================================================
# USER INPUTS
# ==================================================

x0 = 0.00815          # Interface location [m]
xMax = 0.06        # End of water block [m]

H = 0.0381         # Domain height [m]

amplitude = 0.0001     # 0.1 mm
wavelength = 0.001905     # 20 wavelength over height

Ny = 1524               # Number of cells vertically
zMax = 0.001

# ==================================================

dy = H/Ny

with open("sinusoidalRegions.txt","w") as f:

    for i in range(Ny):

        y1 = i*dy
        y2 = (i+1)*dy

        yc = 0.5*(y1+y2)

        xInterface = (
            x0
            + amplitude*np.sin(2.0*np.pi*yc/wavelength)
        )

        f.write(
f"""
    boxToCell
    {{
        box ({xInterface:.8f} {y1:.8f} 0)
            ({xMax:.8f} {y2:.8f} {zMax});

        fieldValues
        (
            volScalarFieldValue p $p1
            volScalarFieldValue alpha.fluid 1.0
            volScalarFieldValue rho.fluid $rho1
        );
    }}

"""
        )

print("Written sinusoidalRegions.txt")