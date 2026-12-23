# install.packages("tidyverse")
library(tidyverse)

# @title Canvas only: data + aesthetics, no geometry yet
ggplot(data = mpg, aes(x = displ, y = hwy))

# Scatter plot: engine displacement (displ) vs highway mpg (hwy)
ggplot(data = mpg, aes(x = displ, y = hwy)) +
  geom_point()

# color-coded by vehicle class
ggplot(data = mpg, aes(x = displ, y = hwy, color = class)) +
  geom_point()

# One fixed color and size for every dot: set OUTSIDE aes()
ggplot(data = mpg, aes(x = displ, y = hwy)) +
  geom_point(color = "steelblue", size = 2, alpha = 0.6)   # alpha = transparency (0 to 1)

# EXERCISE: bar chart of vehicle counts by class
ggplot(data = mpg, aes(x = class, fill = class)) +
  geom_bar()

# unemploy = unemployed people (thousands); pop = population (thousands)
econ <- economics %>%
  mutate(unemployment_rate = unemploy / pop * 100)

ggplot(data = econ, aes(x = date, y = unemployment_rate)) +
  geom_line()

# add labels with labs()
ggplot(data = econ, aes(x = date, y = unemployment_rate)) +
  geom_line(color = "steelblue", linewidth = 0.8) +
  labs(title    = "U.S. Unemployment Rate, 1967–2015",
       subtitle = "Unemployed persons as a share of the total population",
       x        = NULL,                       # dates need no axis title
       y        = "Unemployed (% of population)",
       caption  = "Source: U.S. Federal Reserve (ggplot2 economics dataset)")


# @title Change the look with a theme
ggplot(data = econ, aes(x = date, y = unemployment_rate)) +
  geom_line(color = "steelblue", linewidth = 0.8) +
  labs(title = "U.S. Unemployment Rate, 1967–2015",
       x = NULL, y = "Unemployed (% of population)",
       caption = "Source: ggplot2 economics dataset") +
  theme_minimal(base_size = 13) +
  theme(plot.title = element_text(face = "bold"))

# @title Add regression line and facet_wrap()
ggplot(data = mpg, aes(x = displ, y = hwy)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  facet_wrap(~ drv) +
  labs(title = "Bigger Engines Mean Lower Highway MPG, for Every Drive Type",
       x = "Engine displacement (liters)", y = "Highway MPG") +
  theme_minimal()

# @title Save chart as image -In Posit Cloud, look in the Files pane.)
mpg_chart <- ggplot(data = mpg, aes(x = displ, y = hwy, color = class)) +
  geom_point(size = 2) +
  labs(title = "Engine Size vs. Highway MPG", x = "Displacement (L)", y = "Highway MPG", color = "Vehicle class") +
  theme_minimal()

ggsave("mpg_chart.png", plot = mpg_chart, width = 8, height = 5, dpi = 150)
mpg_chart

#fill in work Step 1a.
class_mpg <- mpg %>%
  group_by(class) %>%
  summarize(avg_hwy = round(mean(hwy), 1), n_models = n())
class_mpg

# Step 1b. Chart it. Two new tools:
ggplot(data = class_mpg, aes(x = reorder(class,avg_hwy), y = avg_hwy)) +
  geom_col(fill = "steelblue") +
  geom_text(aes(label = avg_hwy), hjust = -0.2) +
  expand_limits(y = 32) +          # extra room so the labels aren't cut off
  coord_flip() +
  labs(title = "Compact and Subcompact Cars Lead on Highway MPG", x = NULL, y = "Average highway MPG") +
  theme_minimal()

# Chart 2: The distribution of highway MPG (histogram)
ggplot(data = mpg, aes(x = hwy, fill = drv)) +
  geom_histogram(binwidth = 2, color = "white") +
  labs(title = "Distribution of Highway MPG by Drive Type",
       x = "Highway MPG", y = "Number of models", fill = "Drive type") +
  theme_minimal()

# Chart 3: MPG within each drive type (box plot)
ggplot(data = mpg, aes(x = drv, y = hwy, fill = drv)) +
  geom_boxplot() +
  labs(title = "Front-Wheel Drive Models Get the Best Highway MPG",
       x = "Drive type (4 = 4WD, f = front, r = rear)", y = "Highway MPG") +
  theme_minimal() +
  theme(legend.position = "none")

# @title scatter plot of cty (city MPG) vs. hwy (highway MPG), colored by drv
ggplot(data = mpg, aes(x = cty, y = hwy)) +
  geom_point(aes(color = drv), alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(title = "City and Highway MPG Move Together", x = "City MPG", y = "Highway MPG", color = "Drive") +
  theme_minimal()
