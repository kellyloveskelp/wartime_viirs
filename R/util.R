#### Load libraries.
library(here)
library(lubridate)
library(tidyverse)
library(geomtextpath)
library(broom)
library(knitr)
library(kableExtra)
library(stars)

#### Import data for cities

# Countries of interest: Ukraine, Palestine 

# Countries for control: Romania, Israel

# Define cities in interest areas and control areas
# Three biggest cities in Ukraine (interest area) and Romania (control area)
ukraine <- c('Kiev', 'Kharkiv', 'Odesa')
romania <- c('Bucharest', 'Cluj-Napoca', 'Iasi')

# Three biggest cities in Palestine (interest area) and Israel (control area)
palestine <- c('Ghazzah', 'Hebron', 'Nabulus')
israel <- c('Jerusalem', 'Tel Aviv-Yafo', 'Haifa')

# Load data
urban_areas <- st_read(here("data", "World_Urban_Areas")) |> 
    filter(Name %in% c(ukraine, romania, palestine, israel)) |> 
    st_transform("EPSG:4326")

# Import the NTL CSVs

# Get a list of all CSV file paths in the folder
data_dir <- here("data", "ukr_pal_ntl")

ukr_files <- list.files(
    path = data_dir, 
    pattern = "UKR.*\\.csv$", 
    full.names = TRUE)

pal_files <- list.files(
    path = data_dir, 
    pattern = "PAL.*\\.csv$", 
    full.names = TRUE)

# Setting up dataframes for data analysis.

# Read and bind them into one dataframe
ukr_ntl <- read_csv(ukr_files) |> 
    rename(
        `Average Radiance` = avg_rad,
        `Cloud Cover` = cf_cvg
        ) |> 
    mutate(
        `Average Radiance` = na_if(`Average Radiance`, 0),
        Month = as.integer(month(Date)),
        `Regional Average` = mean(`Average Radiance`, na.rm = TRUE),
        Anomaly = (`Regional Average` - `Average Radiance`),
        Country = NA,
        Season = NA,
        Conflict = NA
        )

pal_ntl <- read_csv(pal_files) |> 
    rename(
        `Average Radiance` = avg_rad,
        `Cloud Cover` = cf_cvg
        ) |> 
    mutate(
        `Average Radiance` = na_if(`Average Radiance`, 0),
        Month = as.integer(month(Date)),
        `Regional Average` = mean(`Average Radiance`),
        Anomaly = (`Regional Average` - `Average Radiance`),
        Country = NA,
        Season = NA,
        Conflict = NA
        )

# If/else statements to assign Country, Season, and Pre/Post-Conflict values.

### Ukraine and Romania

for (i in seq_len(nrow(ukr_ntl))) {
  city <- ukr_ntl$City[i]
  
  if (city %in% ukraine) {
    ukr_ntl$Country[i] <- "Ukraine"
  } else if (city %in% romania) {
    ukr_ntl$Country[i] <- "Romania"
  }
}

for (i in seq_len(nrow(ukr_ntl))) {
  month <- ukr_ntl$Month[i]
  
  if (month %in% c(11:12, 1:3)) { # "Fall back" end of October
    ukr_ntl$Season[i] <- "Winter"
  } else if (month %in% 4:10) { # Spring forward end of March
    ukr_ntl$Season[i] <- "Summer"
  }
}

for (i in seq_len(nrow(ukr_ntl))) {
  date <- ukr_ntl$Date[i]
  
  if (date <= "2022-02-24") {
    ukr_ntl$Conflict[i] <- "Pre-Conflict"
  } else if (date > "2022-02-24") {
    ukr_ntl$Conflict[i] <- "Post-Conflict"
  }
}

### Palestine and Israel

for (i in seq_len(nrow(pal_ntl))) {
  city <- pal_ntl$City[i]
  
  if (city %in% palestine) {
    pal_ntl$Country[i] <- "Palestine"
  } else if (city %in% israel) {
    pal_ntl$Country[i] <- "Israel"
  }
}

for (i in seq_len(nrow(pal_ntl))) {
  month <- pal_ntl$Month[i]
  
  if (month %in% c(11:12, 1:3)) { # "Fall back" end of October
    pal_ntl$Season[i] <- "Winter"
  } else if (month %in% 4:10) { # Spring forward end of March
    pal_ntl$Season[i] <- "Summer"
  }
}

for (i in seq_len(nrow(ukr_ntl))) {
  date <- pal_ntl$Date[i]
  
  if (date <= "2023-10-07") {
    pal_ntl$Conflict[i] <- "Pre-Conflict"
  } else if (date > "2023-10-07") {
    pal_ntl$Conflict[i] <- "Post-Conflict"
  }
}