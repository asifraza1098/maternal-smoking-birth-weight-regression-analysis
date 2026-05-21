############################################################
# Term Project: Maternal Smoking and Infant Birth Weight
# Dataset: bwght from Wooldridge
############################################################

# Install packages if needed
install.packages("wooldridge")
install.packages("tidyverse")
install.packages("stargazer")

# Load packages
library(wooldridge)
library(tidyverse)
library(stargazer)

# Load the dataset
data("bwght")

# View first few rows
head(bwght)

# View variable names
names(bwght)

# Basic structure of the dataset
str(bwght)

# Summary statistics
summary(bwght)

############################################################
# Step 2: Create smoking status variable
############################################################

# Create smoker variable
bwght$smoker <- ifelse(bwght$cigs > 0, 1, 0)

# Check how many mothers smoked vs did not smoke
table(bwght$smoker)

# Add labels for easier graphs later
bwght$smoker_label <- ifelse(bwght$smoker == 1, "Smoker", "Non-smoker")

# Check average birth weight by smoking status
aggregate(bwght ~ smoker_label, data = bwght, mean)

############################################################
# Step 3: Graphs for Term Project
############################################################

library(ggplot2)

# Graph 1: Histogram of birth weight
ggplot(bwght, aes(x = bwght)) +
  geom_histogram(binwidth = 5, color = "black", fill = "lightblue") +
  labs(
    title = "Distribution of Infant Birth Weight",
    x = "Birth Weight in Ounces",
    y = "Number of Observations"
  ) +
  theme_minimal()

# Graph 2: Histogram of cigarettes smoked per day
ggplot(bwght, aes(x = cigs)) +
  geom_histogram(binwidth = 5, color = "black", fill = "lightgreen") +
  labs(
    title = "Distribution of Cigarettes Smoked Per Day",
    x = "Cigarettes Smoked Per Day",
    y = "Number of Observations"
  ) +
  theme_minimal()

# Graph 3: Scatterplot of cigarettes and birth weight
ggplot(bwght, aes(x = cigs, y = bwght)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Cigarettes Smoked and Infant Birth Weight",
    x = "Cigarettes Smoked Per Day",
    y = "Birth Weight in Ounces"
  ) +
  theme_minimal()

# Graph 4: Boxplot of birth weight by smoking status
ggplot(bwght, aes(x = smoker_label, y = bwght)) +
  geom_boxplot(fill = "lightyellow", color = "black") +
  labs(
    title = "Birth Weight by Smoking Status",
    x = "Smoking Status",
    y = "Birth Weight in Ounces"
  ) +
  theme_minimal()

# Graph 5: Scatterplot of family income and birth weight
ggplot(bwght, aes(x = faminc, y = bwght)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Family Income and Infant Birth Weight",
    x = "Family Income",
    y = "Birth Weight in Ounces"
  ) +
  theme_minimal()
############################################################
# Step 4: Regression Models
############################################################

# Model 1: Simple regression
model1 <- lm(bwght ~ cigs, data = bwght)

# Model 2: Add family income and mother's education
model2 <- lm(bwght ~ cigs + faminc + motheduc, data = bwght)

# Model 3: Fuller model with additional controls
model3 <- lm(bwght ~ cigs + faminc + motheduc + fatheduc + parity + male + white, data = bwght)

# View regression results
summary(model1)
summary(model2)
summary(model3)


############################################################
# Step 5: Regression Table
############################################################

library(stargazer)

stargazer(
  model1, model2, model3,
  type = "text",
  title = "Regression Results: Maternal Smoking and Infant Birth Weight",
  dep.var.labels = "Birth Weight in Ounces",
  covariate.labels = c(
    "Cigarettes Per Day",
    "Family Income",
    "Mother's Education",
    "Father's Education",
    "Birth Order",
    "Male",
    "White"
  ),
  omit.stat = c("f", "ser"),
  no.space = TRUE
)

############################################################
# Step 6: Outliers and Missing Values
############################################################

# Check missing values in each variable
colSums(is.na(bwght))

# Summary of main variables
summary(bwght$bwght)
summary(bwght$cigs)
summary(bwght$faminc)

# Boxplot for birth weight outliers
boxplot(
  bwght$bwght,
  main = "Boxplot of Infant Birth Weight",
  ylab = "Birth Weight in Ounces"
)

# Boxplot for cigarette outliers
boxplot(
  bwght$cigs,
  main = "Boxplot of Cigarettes Smoked Per Day",
  ylab = "Cigarettes Per Day"
)

# Identify very low or very high birth weights
bwght[bwght$bwght < 60 | bwght$bwght > 180, ]

# Identify high cigarette use
bwght[bwght$cigs >= 30, ]