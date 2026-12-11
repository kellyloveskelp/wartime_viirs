
source('R/klk_theme.R')
source('R/palettes.R')
source('R/util.R')
set_theme(klk_theme())

# Multivariate, Categorical Regression Analysis

## Question: Is there a difference in VIIRS NTL Radiance before and after wartime conflict?

### Palestine vs Egypt

# Set the reference levels as 1's
pal_ntl$Post_Conflict <- as.numeric(pal_ntl$Conflict == "Post-Conflict") # 1
pal_ntl$Conflict_Country <- as.numeric(pal_ntl$Country == "Palestine") # 1

# Fit regression model
viirs_pal_lm <- lm(`Average Radiance` ~ City + Post_Conflict + Post_Conflict : Conflict_Country, data = pal_ntl)
pal_summary <- summary(viirs_pal_lm)

### Ukraine vs Romania

# Set the reference levels as 1's
ukr_ntl$Post_Conflict <- as.numeric(ukr_ntl$Conflict == "Post-Conflict") # 1
ukr_ntl$Conflict_Country <- as.numeric(ukr_ntl$Country == "Ukraine") # 1

# Fit regression model
viirs_ukr_lm <- lm(`Average Radiance` ~ City + Post_Conflict + Post_Conflict : Conflict_Country, data = ukr_ntl)
summary(viirs_ukr_lm)