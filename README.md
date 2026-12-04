
# Student Academic Performance Analysis

## Overview

This project explores the relationship between university students' academic performance and lifestyle factors, including sleep habits, study hours, and mental stress.

Using a dataset of 10,000 university students, I conducted exploratory data analysis, statistical analysis, data visualization, and regression modeling to investigate factors associated with student GPA.

## Research Questions

- Is there a relationship between students' sleep duration and GPA?
- How are mental stress levels related to academic performance?
- How do sleep, study hours, and stress collectively relate to GPA?
- Do lifestyle and academic patterns differ across gender groups?

## Dataset

- 10,000 university students
- 27 variables
- Includes demographic, academic, and lifestyle information

Key variables explored:
- GPA
- Sleep hours
- Study hours per day
- Mental stress level
- Gender

## Tools & Technologies

- R
- ggplot2
- dplyr
- Statistical analysis
- Linear regression

## Methodology

### 1. Exploratory Data Analysis
- Examined summary statistics and distributions.
- Calculated correlations between selected variables.
- Explored GPA and sleep patterns.

### 2. Data Visualization
- Created GPA and sleep distribution histograms.
- Used scatterplots to examine relationships.
- Created boxplots to compare sleep, GPA, and stress across groups.

### 3. Statistical Analysis
- Performed correlation testing.
- Compared patterns across gender groups.
- Explored relationships between GPA and mental stress.

### 4. Regression Modeling
- Built a linear regression model.
- Developed a multiple linear regression model using sleep hours, mental stress, and study hours to predict GPA.
- Examined model coefficients and statistical significance.

## Key Findings

- Found a positive correlation between sleep duration and GPA (r = 0.232).
- Students sleeping at least 7 hours had a higher average GPA than students sleeping less than 7 hours (3.69 vs. 3.54).
- A multiple regression model incorporating sleep, study hours, and stress achieved an R² of approximately 0.614.

## Future Improvements

- Evaluate regression model performance using a train/test split.
- Calculate RMSE to measure prediction error on unseen data.
- Explore additional variables and relationships through further analysis.
