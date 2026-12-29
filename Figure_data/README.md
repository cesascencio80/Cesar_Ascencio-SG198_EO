# Figure data

Numerical data underlying the figures of the paper.

## Fig. 1

| File | Description |
|---|---|
| `Hamiltonian.m` | MATLAB function that defines the eight-band tight-binding model of space group 198, with spin-orbit coupling |

## Fig. 2

Response coefficients of the tight-binding model against energy.

| File | Description |
|---|---|
| `Fig2_Dxx.csv` | Berry curvature dipole, xx component |
| `Fig2_Kxx.csv` | Gyrotropic magnetic tensor, xx component |
| `Fig2_Gxx.csv` | Magnetoelectric electro-optic tensor, xx component |

The first column is the energy and the second is the coefficient. The values are as calculated, and some must be rescaled to obtain the units used in the figure.

## Fig. 3

Response coefficients of RhSi against energy, from first principles.

| File | Description |
|---|---|
| `RhSi_D_2000.dat`, `RhSi_K_2000.dat`, `RhSi_G_2000.dat` | Calculated values. Column 1 is the energy in eV, and columns 2 to 10 are the xx, xy, xz, yx, yy, yz, zx, zy, and zz components. |
| `plot_D.m`, `plot_K.m`, `plot_G.m` | MATLAB scripts that convert the values to the units of the figure and plot the xx component. The Fermi energy is 17.9723 eV. |

Keep all six files in the same folder when running the scripts.

## Fig. 4

Response data for the 37 materials.

| File | Description |
|---|---|
| `*_responses.dat` | Response coefficients of each material against energy, within 1.5 eV of the Fermi energy. The columns and their units are described at the top of each file. `sig_E0E`, `sig_B_orb`, and `sig_E0B_orb` correspond to **D**, **K**, and **G**. |
| `RhSi_D.dat`, `RhSi_K.dat`, `RhSi_G.dat` | Values used for RhSi in the figure, in place of `RhSi_responses.dat`. They are the same data as in Fig. 3. |
| `materials_data.m` | List of the materials and their Drude conductivities at the Fermi energy |
| `FOM_plot.m` | MATLAB script that calculates the critical electric fields and plots the figure |

## Scaling

The calculated values in the `.dat` files must be multiplied by 0.5 for **D** and **K** and by 0.25 for **G**. The scripts already include these factors.
