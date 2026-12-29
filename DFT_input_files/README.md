# DFT input files

Quantum ESPRESSO input files, with one folder for each material. All calculations are fully relativistic and include spin-orbit coupling.

## Files

| File | Description |
|---|---|
| `*.rlx` | Relaxation of the unit cell and atomic positions (`vc-relax`) |
| `*.scf` | Self-consistent calculation |
| `*.nscf` | Non-self-consistent calculation on the uniform k-point mesh used for Wannier90 |
| `*.nscf.bands` | Band structure calculation along high-symmetry lines |

The pseudopotentials are not included. Their file names are given in each input file.

## Materials

The Fermi energy is the one used for the response data in [`Figure_data`](../Figure_data).

| Material | Lattice constant (Å) | Fermi energy (eV) | Pseudopotentials | Notes |
|---|---|---|---|---|
| AlPd | 4.9038 | 11.9046 | PBE |  |
| AlPt | 4.9125 | 13.4675 | PBE |  |
| AsPdS | 6.0317 | 9.4124 | PBE |  |
| AsPdSe | 6.1806 | 9.9919 | PBE |  |
| BaAsPt | 6.8214 | 10.1749 | PBE |  |
| BaGePt | 6.8331 | 10.3653 | PBE |  |
| BaPIr | 6.5409 | 11.1065 | PBE |  |
| BaPPt | 6.6065 | 11.1488 | PBE |  |
| BeAu | 4.7002 | 13.3373 | PBE |  |
| BiPdSe | 6.5409 | 11.0361 | PBE |  |
| BiTePd | 6.7689 | 10.1699 | PBE |  |
| BiTePt | 6.7700 | 11.0180 | PBE |  |
| CaSiPt | 6.3746 | 9.3845 | PBE |  |
| CoSi | 4.3749 | 17.2691 | PBEsol | no `.rlx` file |
| HfSb | 5.6203 | 12.4491 | PBE |  |
| HfSn | 5.6470 | 13.7348 | PBE |  |
| LaSiIr | 6.4308 | 12.0555 | PBE |  |
| NiAsS | 5.7103 | 11.0406 | PBE |  |
| NiAsSe | 5.8791 | 11.4209 | PBE |  |
| NiPS | 5.5524 | 11.7775 | PBE |  |
| NiSbS | 5.9594 | 10.6404 | PBE |  |
| NiSbSe | 6.1284 | 10.9183 | PBE |  |
| PdGa | 4.9530 | 13.4706 | PBE |  |
| PtGa | 4.9626 | 15.1512 | PBE | files named `GaPt` |
| ReSi | 4.7902 | 18.8032 | PBE |  |
| RhGe | 4.8359 | 18.7338 | PBEsol | files named `GeRh` |
| RhSn | 5.1274 | 18.3590 | PBEsol | files named `SnRh` |
| SbPdSe | 6.4162 | 9.5505 | PBE |  |
| SbTePd | 6.6439 | 8.8255 | PBE |  |
| SiNi | 4.4682 | 16.6867 | PBEsol |  |
| SiTc | 4.7687 | 17.5059 | PBE |  |
| SrGePt | 6.6707 | 9.9236 | PBE |  |
| SrPIr | 6.3798 | 10.5895 | PBE |  |
| SrSiPd | 6.5610 | 8.9380 | PBE |  |
| SrSiPt | 6.5402 | 9.7036 | PBE |  |
| ZrSb | 5.6787 | 11.9402 | PBE |  |

The input files for RhSi will be added.
