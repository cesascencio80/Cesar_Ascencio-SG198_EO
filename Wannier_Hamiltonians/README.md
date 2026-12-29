# Wannier Hamiltonians

One folder for each material. The Hamiltonian of RhSi is included, and those of the other materials will be added.

## Files

| File | Description |
|---|---|
| `*_hr.dat.zip` | Zipped Wannier90 tight-binding Hamiltonian, in eV. Unzip it before use. |
| `*.win` | Wannier90 input file: lattice vectors, atomic positions, energy settings, and k-point mesh |
| `*_centres.xyz` | Centers of the Wannier functions (rows starting with `X`), followed by the atomic positions, in Å |

## Notes

- The Fermi energy of the RhSi Hamiltonian is 17.9723 eV. `RhSi_hr.dat` is about 189 MB after unzipping.
- Fermi energies of the other materials are listed in [`DFT_input_files`](../DFT_input_files).
- The files for PtGa, RhGe, and RhSn are named `GaPt`, `GeRh`, and `SnRh`.
- Settings for other post-processing calculations were removed from the `.win` files. They do not affect the Hamiltonians.
- The Wannier90 input file for SrSiPt will be added with its Hamiltonian.
