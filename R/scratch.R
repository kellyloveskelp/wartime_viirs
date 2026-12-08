# Load rasters

# Set directory for folder
rast_dir <- here::here("data", "viirs")

# Create a list of all images that have the extension .tif and contain the word band
ukraine_rasters <- list.files(rast_dir,
                             pattern = glob2rx("*Ukraine*.tif$"),
                             full.names = TRUE)

palestine_rasters <- list.files(rast_dir,
                             pattern = glob2rx("*Palestine*.tif$"),
                             full.names = TRUE)

# Create a raster stacks
ukraine_stack <- rast(ukraine_rasters)
palestine_stack <- rast(palestine_rasters)

# Pull avg_rad for each city over time, clipped by city geometry.

# # 1st attempt with Kiev
# for cities in c(ukraine, romania):
#     city_polygon <- st_geometry(filter(urban_areas, Name == cities))
#     city_viirs <- extract(ukraine_stack, city_polygon, fun = mean)
#     # city_avg <- mean(city_viirs)

#     {cities}_df <- as.data.frame(city_viirs, xy = TRUE)

# Outputs dataframes for all 12 cities...