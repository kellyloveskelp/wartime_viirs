# Using VIIRS NTL to estimate wartime destruction

**Authors**: Kelly Morgan
**Contributors**: Max Czapanskiy and the MEDS 2027 cohort <3

This project uses VIIRS Nighttime Lights (NTL) to assess changes in NTL before and after wartime conflict.

## Contents
```text
├── _quarto.yaml
├── data
│   └── ukr_pal_ntl
│   └── ukr_rom_pal_egp_ntl
│   └── World_Urban_Areas
├── docs
│   └── reports
│       └── blog-post.html
├── R
│   ├── klk_theme.R
│   ├── palettes.R
│   └── util.R
├── README.md
├── reports
│   └── blog-post.qmd
└── wartime_viirs.R
```

## Data

The VIIRS NTL data for this project and script to generate NTL rasters for each city can be used and shared on [Google Earth Engine](https://code.earthengine.google.com/a244f0293eb30c0af3b21ff71760e27b).


### References

1. Council on Foreign Relations. (2026, October 26). Israeli-Palestinian conflict. Global Conflict Tracker. https://www.cfr.org/global-conflict-tracker/conflict/israeli-palestinian-conflict

2. Earth Observation Group. (n.d.). Russia-Ukraine war as seen by DNB. Payne Institute for Public Policy, Colorado School of Mines. https://eogdata.mines.edu/products/special_topics/russia_ukraine_war.html

3. Harvard Ukrainian Research Institute (HURI). (n.d.). Background. Russo-Ukrainian War, Harvard University. https://war.huri.harvard.edu/background/

4. Kuo, C. (2026, January 1). Chapter 11: Difference in differences (DiD). Modern Causal Inference: Methods and Applications. Medium. https://medium.com/causal-inference-methods-models-and-applications/difference-in-differences-did-160a6387fded

5. NASA Earthdata. (2026, December 4). Black Marble. https://www.earthdata.nasa.gov/data/projects/black-marble

6. Wolfe, D. (2022, March 3). Satellite imagery shows Ukraine going dark. CNN. https://www.cnn.com/interactive/2022/03/world/ukraine-satellite-images/