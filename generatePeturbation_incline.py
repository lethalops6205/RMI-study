import numpy as np

# ==================================================
# USER INPUTS
# ==================================================

# Domain
Lx = 0.06
Ly = 0.0381
zMax = 0.001

# Interface
x_bottom = 0.00815      # Interface location at y = 0
beta = 43.0          # Angle from vertical

# Perturbation
A = 0.0001              # Amplitude (0.1 mm)
lam = 0.001905          # Wavelength measured ALONG the interface

# Resolution
Ny = 2540

# ==================================================

theta = np.deg2rad(beta)

# Angle from horizontal
#theta = np.pi/2 - beta

# Straight interface equation
x_top = x_bottom + Ly*np.tan(theta)
m = (x_top - x_bottom)/Ly

# Interface length
Lint = np.sqrt((x_top-x_bottom)**2 + Ly**2)

dy = Ly/Ny

#print(f"Interface angle from horizontal : {np.rad2deg(theta):.2f} deg")
print(f"Interface angle from vertical   : {beta:.2f} deg")
print(f"Interface length                : {Lint:.6f} m")
print(f"Wavelength                      : {lam:.6f} m")
print(f"Amplitude                       : {A*1000:.3f} mm")

with open("sinusoidalRegions.txt","w") as f:

    for i in range(Ny):

        y1 = i*dy
        y2 = (i+1)*dy
        yc = 0.5*(y1+y2)

        # Straight inclined interface
        xb = x_bottom + m*yc

        # Distance measured ALONG the interface
        s = yc/np.cos(theta)

        # Sinusoidal perturbation
        delta = A*np.sin(2*np.pi*s/lam)

        # Apply perturbation in X direction
        xInterface = xb + delta

        f.write(f"""
    boxToCell
    {{
        box ({xInterface:.8f} {y1:.8f} 0)
            ({Lx:.8f} {y2:.8f} {zMax});

        fieldValues
        (
            volScalarFieldValue p $p1
            volScalarFieldValue alpha.fluid 1.0
            volScalarFieldValue rho.fluid $rho1
        );
    }}

""")

print("\nWritten sinusoidalRegions.txt")