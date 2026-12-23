library(dplyr)

mtcars %>%
  group_by(cyl) %>%
  summarise(n = n(), mpg_mean = mean(mpg), hp_max = max(hp), .groups = "drop") %>%
  arrange(desc(mpg_mean)) %>%
  print()
