---
title: 'PHANTOM: Profile and Halo Analysis for Numerous Theoretical Dark Matter Observables'
tags:
  - MATLAB
  - dark matter
  - halo profiles
  - astrophysics
  - cosmology
  - NFW
  - soliton
  - ultra-light dark matter
authors:
  - name: Thaher Al-Saleh
    orcid: 0000-0000-0000-0000
    affiliation: 1
affiliations:
  - name: Department of Physics, Applied Physics and Astronomy, Rensselaer Polytechnic Institute, Troy, NY, USA
    index: 1
date: 28 April 2026
bibliography: paper.bib
---

# Summary

`PHANTOM` (Profile and Halo Analysis for Numerous Theoretical Dark Matter Observables) is an open-source MATLAB toolbox for computing, fitting, and comparing theoretical dark matter halo density profiles. The software consolidates a broad set of well-established analytical profile models—including NFW, Hernquist, Burkert, Einasto, and ultra-light dark matter (ULDM) soliton profiles—into a single, unified, and user-friendly framework. `PHANTOM` enables researchers and students to rapidly evaluate radial density distributions, enclosed mass functions, circular velocity curves, and related observables without the overhead of re-implementing standard equations from scratch across individual research projects.

# Statement of Need

Dark matter halo profiling is a foundational task in observational and theoretical astrophysics, underpinning studies of galaxy rotation curves, gravitational lensing, satellite galaxy populations, and constraints on dark matter particle models. Despite the maturity of the field, no unified open-source MATLAB package previously existed that brings together the full suite of commonly used halo profile models alongside their key derived observables. Researchers working in MATLAB—particularly those in instrumentation-heavy or data-analysis workflows—have historically been forced to implement these profiles individually, often without standardized validation or cross-comparison capability.

`PHANTOM` addresses this gap by providing a modular, well-documented MATLAB codebase that implements multiple halo density profiles within a consistent interface. This is particularly valuable for:

- Graduate students and newcomers to dark matter astrophysics who need a reliable reference implementation
- Researchers fitting observed rotation curves or lensing data to theoretical profiles
- Projects exploring ULDM or fuzzy dark matter (FDM) scenarios, where the soliton core profile is critical
- Rapid prototyping and cross-model comparison without switching computational environments

Existing tools such as `pyHalo` [@gilman2020], `profiley` [@sifon2020], and `halomod` [@murray2021] are Python-based and serve overlapping but distinct purposes (e.g., lensing population rendering, Fourier-space halo modeling). `PHANTOM` uniquely targets the MATLAB ecosystem with a focus on direct profile evaluation and observable computation, complementing rather than duplicating these tools.

# Software Description

`PHANTOM` is implemented entirely in MATLAB and requires no external toolboxes beyond base MATLAB. The package is structured around a set of profile functions, each accepting a radial coordinate array and a parameter structure, and returning the corresponding density, enclosed mass, or circular velocity. Key implemented profiles include:

- **NFW profile** [@navarro1997]: \(ho(r) = rac{ho_s}{(r/r_s)(1 + r/r_s)^2}\)
- **Hernquist profile** [@hernquist1990]: \(ho(r) = rac{M}{2\pi} rac{a}{r(r+a)^3}\)
- **Burkert profile** [@burkert1995]: a cored isothermal profile widely used for dwarf galaxies
- **Einasto profile** [@einasto1965]: a flexible exponential form commonly fit to N-body simulations
- **ULDM soliton profile** [@schive2014]: \(ho(r) = ho_c \left[1 + 0.091\left(r/r_cight)^2ight]^{-8}\), describing the quantum pressure-supported core in fuzzy dark matter models

Each profile module is accompanied by functions to compute the enclosed mass \(M(<r)\) and circular velocity \(V_c(r) = \sqrt{GM(<r)/r}\), enabling direct comparison to observed galaxy rotation curves. The software also includes example scripts demonstrating profile fitting workflows.

# Research Context

The implementation of the ULDM soliton profile is of particular relevance in the context of current observational tests of fuzzy dark matter. Recent work using strong gravitational lensing flux ratios from quadruply imaged quasars has placed constraints on ULDM particle masses, favoring CDM over ULDM with boson masses \(m_\psi < 10^{-21.5}\) eV at odds of 4:1 to 8:1 [@laroche2022]. Similarly, cosmic shear analyses using DES Year 1 data have set lower limits of \(\log_{10}(m/	ext{eV}) > -23\) at 95% confidence [@dentler2022]. `PHANTOM` provides the profile infrastructure necessary to rapidly reproduce and extend such analyses in MATLAB.

# Availability

`PHANTOM` is freely available under the MIT License on GitHub at [https://github.com/matc-thaher/PHANTOM](https://github.com/matc-thaher/PHANTOM) and archived on Zenodo with DOI `10.5281/ZENODO.19700919`. The package is also listed on MATLAB Central File Exchange.

# Acknowledgements

The author thanks the Department of Physics, Applied Physics and Astronomy at Rensselaer Polytechnic Institute for institutional support.

# References
