# Statistical Analysis

This directory contains the R scripts and analysis for the Social Media Censorship and Rebellion project.

## Files

- `linear_regression_rebellion.R` - Main statistical analysis script performing linear regression on the experimental data
- `RebellionR.Rmd` - R Markdown document with detailed analysis and visualizations

## Analysis Overview

The statistical analysis examines the relationship between social media censorship and rebellion outbreaks across four experimental conditions:

1. **Condition 1**: No censorship
2. **Condition 2**: Partial censorship  
3. **Condition 3**: Heavy censorship
4. **Condition 4**: Complete censorship

## Key Variables

- **Dependent Variable**: Number of rebelling agents
- **Independent Variables**: 
  - Censorship level
  - Government legitimacy
  - Social media influence parameters
  - Agent vision range

## Running the Analysis

1. Ensure R is installed with required packages
2. Set working directory to the project root
3. Run: `source("analysis/linear_regression_rebellion.R")`
4. For detailed analysis: open `analysis/RebellionR.Rmd` in RStudio

## Results

The analysis reveals complex non-linear relationships between censorship and rebellion, with some censorship levels potentially increasing rather than decreasing civil unrest.

Detailed results are available in the `docs/` directory.