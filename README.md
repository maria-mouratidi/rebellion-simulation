# Social Media Censorship and Rebellion Simulation

A Multi-Agent Systems project investigating how social media censorship affects the outburst of rebellions in societies, using an extended NetLogo model based on Epstein's 2002 Rebellion model.

![Demo](demo.gif)
*Simulation showing rebellion dynamics with high government legitimacy and low censorship*

## Overview

This project extends Joshua Epstein's classic "Rebellion" model to examine the relationship between social media censorship and civil unrest. The original model simulates civil violence and decentralized upheaval dynamics. Our extension introduces social media networks and censorship mechanisms to understand their impact on rebellion outbreaks.

**Research Question:** How does the censorship of social media affect the outburst of rebellions?

## Details

- **Extended NetLogo Model**: Enhanced version of Epstein's Rebellion model
- **Social Media Networks**: Each agent connects to 10 others through social links
- **Censorship Simulation**: Configurable social media censorship mechanisms
- **Statistical Analysis**: R-based analysis of experimental results
- **Multiple Conditions**: Four experimental conditions with varying censorship levels

### Prerequisites

- [NetLogo 6.0+](https://ccl.northwestern.edu/netlogo/)
- [R 4.0+](https://www.r-project.org/) (for statistical analysis)
- Required R packages: (see `analysis/` directory)

### Usage

1. **Run the Simulation**:
   - Open `models/social_media_rebellion_model.nlogo` in NetLogo
   - Adjust parameters using the interface sliders
   - Click "setup" then "go" to run the simulation

2. **Analyze Results**:
   - Use the R script in `analysis/linear_regression_rebellion.R`
   - Processed data is available in `data/processed/`

## Project Structure

```
rebellion-sim/
├── README.md                          # This file
├── models/                            # NetLogo simulation models
│   ├── social_media_rebellion_model.nlogo    # Main extended model
│   └── original_epstein_rebellion_model.nlogo # Original Epstein model
├── data/                              # Experimental data
│   ├── raw/                          # Raw experimental results
│   │   ├── condition1.xlsx          # No censorship condition
│   │   ├── condition2.csv           # Partial censorship  
│   │   ├── condition3.xlsx          # Heavy censorship
│   │   ├── condition4.csv           # Complete censorship
│   │   └── data_creation.txt        # Dataset creation notes
│   └── processed/                    # Cleaned and processed datasets
│       └── rebellion_data.csv       # Combined dataset for analysis
├── analysis/                          # Statistical analysis scripts
│   ├── linear_regression_rebellion.R     # Main R analysis script
│   └── RebellionR.Rmd                    # R Markdown analysis document
├── docs/                             # Documentation and reports
│   ├── report.pdf                  # Project report
│   ├── RebellionR.Rmd              # R Markdown analysis
│   ├── RebellionR.docx             # R analysis document
│   ├── R_output.docx               # R code output
│   └── data_creation.txt           # Conditions definition
```

## Model Description

### Original Epstein Model
- **Agents**: Civilians and cops in a grid environment
- **Behavior**: Civilians rebel based on grievance vs. arrest risk
- **Parameters**: Government legitimacy, perceived hardship, vision range

### Our Extensions
- **Social Media Networks**: Each civilian connects to 10 others
- **Enhanced Information Flow**: Agents aware of neighbors + social network
- **Censorship Mechanisms**: Configurable social media restrictions
- **Network Effects**: Rebellion decisions influenced by online connections

### Key Parameters
- `government-legitimacy`: How legitimate citizens perceive the government
- `vision`: How far agents can see in their local neighborhood
- `social-media-influence`: Strength of social media network effects
- `censorship-level`: Degree of social media censorship

## Experimental Design

The study examines four experimental conditions:
1. **Condition 1**: No censorship, full social media access
2. **Condition 2**: Partial censorship, limited information flow
3. **Condition 3**: Heavy censorship, restricted networks
4. **Condition 4**: Complete censorship, no social media

Each condition was tested with multiple parameter combinations to understand the relationship between censorship and rebellion dynamics.

## Results Summary

The analysis reveals that social media censorship has complex effects on rebellion outbreaks:
- **Counterintuitive Effects**: Some censorship levels may actually increase rebellion
- **Network Dependencies**: Social media structure influences rebellion spread
- **Parameter Sensitivity**: Results vary significantly with perceived government legitimacy

*Results and statistical analysis available in `docs/report.pdf`*

## Contributors

- Aoife Cross Gorman
- Luca Simonetti
- Olivia Pǎcălău
- Jan Pasnagel
- Maria Mouratidi
- Agata Mosińska

*Tilburg University, November 2021*

## References

- Epstein, J. M. (2002). Modeling civil violence: An agent-based computational approach. *Proceedings of the National Academy of Sciences*, 99(3), 7243-7250.
- Wilensky, U. (2004). NetLogo Rebellion model. Northwestern University, Evanston, IL.