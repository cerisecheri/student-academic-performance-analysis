library(ggplot2)
library(dplyr)
df <- read.csv("data/global_university_students_performance_habits_10000.csv")

#Data exploration
names(df)
summary(df$GPA)
summary(df$sleep_hours)

cat("Correlation coefficient:", cor(df$GPA, df$sleep_hours))

#Data visualization

p1 <- ggplot(df, aes(x = GPA)) +
  geom_histogram(fill = "pink", color = "white", bins = 25) +
  labs(title = "GPA Distribution", x = "GPA", y = "Number of People") +
  theme_minimal()
p1


p2 <- ggplot(df, aes(x = sleep_hours)) +
  geom_histogram(fill = "hotpink", color = "white", bins = 10) +
  labs(title = "Sleep Hours Distribution", x = "Sleep Hours", y = "Number of People"
       ) +
  theme_minimal()
p2


p3 <- ggplot(df, aes(x = GPA, y = sleep_hours)) +
  geom_point(alpha = 0.3, color = "hotpink") +
  geom_smooth(method = "lm", color = "purple") +
  labs(title = "Effect of GPA on Sleep Hours",
       x = "GPA",
       y = "Sleep Hours") +
  theme_minimal()
p3

df_binned <- df %>%
  mutate(GPA_Group = cut(GPA, breaks = seq(1.5, 4.0, by = 0.5)))

p4 <- ggplot(df_binned, aes(x = GPA_Group, y = sleep_hours, fill = GPA_Group)) +
  geom_boxplot(outlier.alpha = 0.2) +
  labs(title = "Sleep Distribution across GPA Groups",
       x = "GPA Range",
       y = "Hours of Sleep") +
  theme_minimal() +
  scale_fill_brewer(palette = "RdYlGn", direction = -1)
p4

# 4. HYPOTHESIS TESTING
# Pearson Correlation Test
cor_test <- cor.test(df$GPA, df$mental_stress_level)
print(cor_test)

# 5. MODELING (LINEAR REGRESSION)
# Creating the model
model <- lm(mental_stress_level ~ GPA, data = df)

# Displaying the results (This is what you saw in your screenshot)
summary(model)

# 6. PREDICTION
# Predicting stress for a student with a 3.8 GPA
new_data <- data.frame(GPA = 3.8)
predict(model, new_data)



#-------------------------------

# 1. Calculate stats
gender_stats <- df %>%
  group_by(gender) %>%
  summarise(
    Avg_Stress = mean(mental_stress_level, na.rm = TRUE)
  )

# 2. Use 'as.data.frame' to force R to show more decimals
print(as.data.frame(gender_stats))

# 3. OR use 'options' to show even more (up to 10 digits)
options(digits = 10)
print(gender_stats)



# Graph for gendered stress distribution
ggplot(df, aes(x = gender, y = mental_stress_level, fill = gender)) +
  geom_boxplot(alpha = 0.7) +
  scale_fill_manual(values = c("Female" = "#f8766d", "Male" = "#00bfc4")) +
  labs(title = "Stress Levels by Gender",
       y = "Stress Level (1-10)") +
  theme_minimal() +
  theme(legend.position = "none")

# 2. Sleep by Gender (The missing piece!)
ggplot(df, aes(x = gender, y = sleep_hours, fill = gender)) +
  geom_boxplot(alpha = 0.7) +
  scale_fill_manual(values = c("Female" = "#f8766d", "Male" = "#00bfc4")) +
  labs(title = "Sleep Hours by Gender",
       y = "Hours of Sleep") +
  theme_minimal() +
  theme(legend.position = "none")



# 1. Calculate Sleep vs GPA Averages
gender_stats_gpa <- df %>%
  group_by(gender) %>%
  summarise(
    Avg_Sleep = mean(sleep_hours, na.rm = TRUE),
    Avg_GPA = mean(GPA, na.rm = TRUE)
  )
print(as.data.frame(gender_stats_gpa)) # Shows raw decimals

# 3. Graph for GPA by Gender
ggplot(df, aes(x = gender, y = GPA, fill = gender)) +
  geom_boxplot(alpha = 0.7) +
  labs(title = "GPA Distribution by Gender", y = "GPA (0.0 - 4.0)") +
  theme_minimal()


#-------------------------------------

# 1. Run the Multiple Regression Model
# This combines Sleep, Stress, and Study Hours to predict GPA
multi_model <- lm(GPA ~ sleep_hours + mental_stress_level + study_hours_per_day, data = df)

# 2. Generate the Summary Table
# This is the "Second Picture" for your expanded prediction slide
summary(multi_model)


