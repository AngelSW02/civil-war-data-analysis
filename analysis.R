# Civil War Data Analysis - Portfolio Demo
# Uses synthetic data only. The original client dataset is confidential.

library(dplyr)
library(ggplot2)

data_demo <- read.csv("demo_civil_war_data.csv", check.names = FALSE)

data_demo2 <- data_demo %>%
  mutate(
    Year_of_Death = as.integer(`Year of Death`),
    Pension_File_Year_num = as.integer(`Pension File Year`),
    Interval_to_pension_years_num = as.numeric(`Interval to pension years`),
    Age_num = as.numeric(`Age at Enlistment`)
  )

p1 <- data_demo2 %>%
  count(Year_of_Death, name = "Deaths") %>%
  arrange(Year_of_Death) %>%
  ggplot(aes(x = Year_of_Death, y = Deaths)) +
  geom_line() +
  geom_point() +
  labs(title = "Deaths per Year", x = "Year of Death", y = "Number of Deaths")

print(p1)

p2 <- data_demo2 %>%
  count(Pension_File_Year_num, name = "Pension_Files") %>%
  arrange(Pension_File_Year_num) %>%
  ggplot(aes(x = Pension_File_Year_num, y = Pension_Files)) +
  geom_line() +
  geom_point() +
  labs(title = "Pension Files per Year", x = "Pension File Year", y = "Number of Pension Files")

print(p2)

cat("Mean enlistment age:", mean(data_demo2$Age_num, na.rm = TRUE), "\n")
cat("Median enlistment age:", median(data_demo2$Age_num, na.rm = TRUE), "\n")

cat("Mean pension interval:", mean(data_demo2$Interval_to_pension_years_num, na.rm = TRUE), "\n")
cat("Median pension interval:", median(data_demo2$Interval_to_pension_years_num, na.rm = TRUE), "\n")

print(data_demo2 %>% count(`Cause of Death`, sort = TRUE) %>% slice_head(n = 10))
print(data_demo2 %>% count(`State of Death`, sort = TRUE) %>% slice_head(n = 10))
print(data_demo2 %>% count(County, sort = TRUE) %>% slice_head(n = 10))
