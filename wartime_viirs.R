
source('R/klk_theme.R')
source('R/palettes.R')
source('R/util.R')
set_theme(klk_theme())

# Multivariate, Categorical Regression Analysis

## Question: Is there a difference in VIIRS NTL Radiance before and after wartime conflict?

### Palestine vs Egypt

# Set the reference levels
# pal_ntl$Country <- relevel(as.factor(pal_ntl$Country), ref = "Palestine")

# pal_ntl$Conflict <- relevel(as.factor(pal_ntl$Conflict), ref = "Pre-Conflict")

pal_ntl$Post_Conflict <- as.numeric(pal_ntl$Conflict == "Post-Conflict") # 1
pal_ntl$Conflict_Country <- as.numeric(pal_ntl$Country == "Palestine") # 1

# Fit regression model
viirs_pal_lm <- lm(`Average Radiance` ~ City + Post_Conflict + Post_Conflict : Conflict_Country, data = pal_ntl)
pal_summary <- summary(viirs_pal_lm)

### Ukraine vs Romania

# Set the reference levels
ukr_ntl$Country <- relevel(as.factor(ukr_ntl$Country), ref = "Ukraine")

ukr_ntl$Conflict <- relevel(as.factor(ukr_ntl$Conflict), ref = "Pre-Conflict")

# Fit regression model
viirs_ukr_lm <- lm(`Average Radiance` ~ City + Country : Conflict, data = ukr_ntl)
summary(viirs_ukr_lm)

## **Question:** Does season have a significant effect on the relationship between VIIRS NTL and wartime conflict?

## Palestine vs Egypt
# Set the reference level
pal_ntl$Season <- relevel(as.factor(pal_ntl$Season), ref = "Summer")

seasonal_pal_lm <- lm(`Average Radiance` ~ Country / Conflict + Season, data = pal_ntl)
summary(seasonal_pal_lm)

## Ukraine vs Romania
# Set the reference level
ukr_ntl$Season <- relevel(as.factor(ukr_ntl$Season), ref = "Summer")

seasonal_ukr_lm <- lm(`Average Radiance` ~ Country / Conflict + Season, data = ukr_ntl)
summary(seasonal_ukr_lm)

# ANOVA test on lm()'s.

pal_anova <- anova(viirs_pal_lm, seasonal_pal_lm)
pal_anova

ukr_anova <- anova(viirs_ukr_lm, seasonal_ukr_lm)
ukr_anova