# Data Directory

This directory contains all experimental data from the Social Media Censorship and Rebellion simulation study.

## Structure

### `raw/`
Contains original experimental output tables:
- `condition1.xlsx` - No censorship condition
- `condition2.csv` - Partial censorship condition  
- `condition3.xlsx` - Heavy censorship condition
- `condition4.csv` - Complete censorship condition

### `processed/`
Contains cleaned and processed datasets:
- `rebellion_data.csv` - Combined and cleaned dataset used for statistical analysis

## Data Description

Each condition dataset includes:
- **Run ID**: Unique identifier for each simulation run
- **Time Steps**: Temporal progression of the simulation
- **Agent States**: Number of quiet, rebellious, and jailed agents
- **Parameters**: Government legitimacy, vision, social media settings
- **Outcomes**: Rebellion counts, arrest rates, network effects

## Data Collection

Data was collected from NetLogo simulations with:
- Multiple runs per condition for statistical reliability
- Consistent parameter ranges across conditions
- Systematic variation of censorship levels
- Recording of both agent-level and aggregate behaviors

## Usage

The processed data in `rebellion_data.csv` is ready for analysis with the R scripts in the `analysis/` directory. Raw data files are preserved for reference and potential reprocessing.