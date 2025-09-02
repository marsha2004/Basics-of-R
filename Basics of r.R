Hamza_array <- c(4,23,67,36)
installed.packages()
library(tidyverse)

data()
View(starwars)
starwars %>%
  select(gender,species,height,mass) %>% 
  filter(species=='Human') %>% 
  na.omit() %>% 
  mutate(height= height/100) %>% 
  mutate(BMI = mass/height^2) %>% 
  group_by(gender) %>% 
  summarise(Average_BMI=mean(BMI))


  
