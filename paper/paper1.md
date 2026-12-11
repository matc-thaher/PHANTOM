---
title: 'PHANTOM: A MATLAB toolbox connecting linear field statistics to dark matter halo observables'
tags:
  - MATLAB
  - Octave
  - cosmology
  - dark matter
  - halo model
  - Lambda-Cold Dark Matter
  - fuzzy dark matter
  - warm dark matter
authors:
  - name: Mohammad Abu Thaher Chowdhury
    orcid: 0000-0002-7578-6832
    affiliation: 1
affiliations:
  - name: Department of Physics, Applied Physics, and Astronomy, Rensselaer Polytechnic Institute, Troy, NY, USA
    index: 1
date: 11 December 2026
bibliography: paper.bib
---

# Summary

PHANTOM (Profile and Halo Analysis for Numerous Theoretical dark Matter Observables) is a MATLAB toolbox that computes dark matter halo quantities starting from the linear density field. A cosmology module supplies the background expansion, the linear growth factor, the linear matter power spectrum, the density variance, and the correlation function. A halo module builds on these to provide halo mass functions, linear halo bias, density profiles, and concentration–mass relations. Cold (CDM), warm (WDM), and fuzzy dark matter (FDM) scenarios are supported. From the resulting halo structure, the toolbox returns enclosed mass, circular velocity, projected surface density, line-of-sight velocity dispersion, and lensing convergence on user-defined grids. The functions also run under GNU Octave. The code is released under the MIT licence.

# Statement of need

Halo density profiles, mass functions, and concentration–mass relations enter the dynamical modelling of galaxies, gravitational lensing analyses, and the interpretation of large-scale structure surveys. These prescriptions must be implemented in software before they can be applied to data. Many instrument models, survey pipelines, and fitting codes in astronomy are written in MATLAB. Researchers working in that environment have either ported output from Python packages by hand or reimplemented published fitting functions piecemeal, and each route requires its own validation. PHANTOM provides these models natively in MATLAB, so that cosmology, halo statistics, and halo structure can be called from within existing analysis pipelines. It also covers WDM and FDM, including the soliton–NFW composite halo profile [@Schive:2014] that the Python packages named below do not provide. The intended users are researchers whose analysis code already runs in MATLAB or Octave and who need halo calculations for CDM, WDM, and FDM in one code base.

# State of the field

The Python package `colossus` [@Diemer:2018] collects cosmology, large-scale structure, and halo calculations behind a single interface. The packages `hmf` [@Murray:2013] and `halomod` [@Murray:2021] provide halo mass function and halo model calculations. To the author's knowledge, no public MATLAB package offers an equivalent set of models. PHANTOM therefore reimplements the shared models natively and checks them against these Python packages, rather than wrapping them. It adds WDM and FDM mass functions, bias, concentration relations, and the FDM soliton–halo profile. Contributing the models to `colossus` instead was not suitable, because the goal is a package that MATLAB users can call without a Python installation.

# Software design

PHANTOM is a modular collection of functions arranged in five layers (\autoref{fig:arch}). A single `cosmology` structure sits at the base. It stores the input parameters as scalar fields and the derived quantities (expansion rate, growth, power spectrum) as function handles. The structure is built once and passed as an argument to every downstream function. This avoids global state and allows several cosmologies to coexist in one session. Field statistics feed halo statistics, which feed halo structure, and the profile-derived observables sit at the end of the call graph and depend on no higher module.

![Software architecture of PHANTOM. Arrows indicate data flow from the cosmology structure to the profile-derived observables.\label{fig:arch}](figures/architecture.png)

New models are added through string-keyed dispatcher functions. A contributor implements the dispatcher interface and adds an entry to the relevant switch block, so calling scripts remain unchanged. The current release contains 8 linear power spectrum models, 27 halo mass functions, 13 halo bias models, 15 concentration–mass relations, and 4 CDM and 3 FDM density profiles. The power spectrum can also be supplied by CAMB [@Lewis:2000] or axionCAMB [@Hlozek:2015] through an optional Python bridge. The full list of implemented models, with the primary reference for each, is given in the online documentation and an extended description is available on arXiv [@Chowdhury:2026]. The core modules require MATLAB R2021b or later and no additional MATLAB toolboxes.

Two design choices prioritise numerical transparency over speed. The variance $\sigma(R,z)$ is obtained by direct numerical integration, and the concentration–mass relation is solved by root finding at every call. `colossus` instead precomputes interpolation tables. On a single laptop core, PHANTOM is faster than `colossus` for the power spectrum but slower for the other tested quantities, by a factor of about 2 to 50 depending on the module (for example 0.114 s against 0.0034 s for the Ishiyama et al. concentration model). These timings remain adequate for single-halo analysis, profile fitting, and moderate parameter sweeps in mass and redshift.

# Validation and example

The `tests/` directory contains unit tests for the public functions, and `examples/` contains reference scripts. Core routines were compared with `colossus`, `hmf`, and `halomod` for models shared between the codes. The Eisenstein–Hu power spectra [@Eisenstein:1998] agree with `colossus` to better than 0.03 per cent over $10^{-4} \le k \le 10^{2}\,h\,\mathrm{Mpc}^{-1}$. The variance agrees to within about 0.2 per cent over most of the radial range and to within 2 per cent against `hmf`. Halo mass functions, such as the Tinker et al. fit [@Tinker:2008], agree at the sub-percent level for $10^{8} \lesssim M/(h^{-1}M_\odot) \lesssim 10^{14}$. NFW and Hernquist profiles agree to 0.1 per cent, and concentration–mass relations agree to better than 1 to 2 per cent for $10^{8}$ to $10^{15}\,h^{-1}M_\odot$, including the Ishiyama et al. calibration [@Ishiyama:2021]. The correlation function agrees to within 1.5 per cent, with the largest deviations at the zero crossing near $100\,h^{-1}\mathrm{Mpc}$, where the relative error is ill-defined.

The example in \autoref{fig:rot} builds circular-velocity curves for two SPARC galaxies from a single call per halo. It compares an NFW profile with a soliton–NFW composite, using the core–halo mass relation [@Schive:2014] and a concentration drawn from the CDM relation. The halo and boson masses are illustrative choices and are not constraints on the dark matter content of these systems.

![Circular-velocity curves for NGC 2403 and UGCA 442 computed with PHANTOM, with an NFW halo (blue) and a soliton–NFW composite (red).\label{fig:rot}](figures/rotation_curves.png)  

# Research impact

PHANTOM is released on GitHub and archived on Zenodo, and an extended description is available on arXiv [@Chowdhury:2026]. It is used in the author's research on fuzzy dark matter. It supplies the halo properties for the study "Cosmological Evolution of Soliton-Halo Assembly and its Impact on the Diversity of Low-Mass Structures in Fuzzy Dark Matter" [@Chowdhury:inprep], which is complete and under co-author review. The author is using it to read halo properties for a second project and continues to extend the repository as that work proceeds.

# AI usage disclosure

Generative AI was used in a limited, supporting role during the development of PHANTOM. Claude Sonnet (versions 4 to 5, and currently version 5.5) was used to write the documentation text inside the code, meaning the header comments, function descriptions, and inline comments that explain what each function does. It was also used occasionally to clean up existing code, for example to tidy formatting and improve readability. It was not used to write the code logic, to derive or implement any equation, or to select the models and numerical methods. The author wrote these and takes full responsibility for them. The author reviewed all AI-written documentation and cleaned-up code individually before it entered the repository. The author also runs the code regularly in his own research and updates it as part of that work. The numerical results reported in this paper come from the unit tests and from comparisons with independent codes (`colossus`, `hmf`, and `halomod`), and they do not depend on AI-generated content.

# Acknowledgements

The author thanks the developers of `colossus`, whose implementation served as the primary validation benchmark, and the developers of CAMB and axionCAMB. This work received no external funding.

# References