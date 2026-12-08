#install.packages("ggplot2")
library(ggplot2)
library(tidyverse)

## My own asthetic
## Inspired by NYT and GMRI

klk_theme <- function() {
  theme_minimal(
    base_family = "Avenir Next",
  ) +
    theme(
      plot.title = element_text(
        size = 18,
        face = "bold",
        color = "#12544F", # dark teal
        margin = margin(b = 10),
        hjust = 0.5 #centered
      ),
      plot.subtitle = element_text(
        size = 14,
        face = "italic",
        color = "#2A835F",
        margin = margin(b = 5),
        hjust = 0.5 #centered
      ),
      plot.caption = element_text(
        size = 10,
        color = "#2A835F",
        margin = margin(t = 15),
        hjust = 0.5
      ),
      axis.title = element_text(
        size = 12,
        face = "bold",
        color = "#12544F", # light teal
      ),
      axis.text = element_text(
        size = 12,
        face = "plain",
        color = "#12544F", # light teal
      ),
      legend.position = "right",
      legend.text = element_text(
        size = 9,
        face = "plain",
        color = "#777777", # medium grey
      ),
      legend.title = element_text(
        size = 10,
        face = "plain",
        color = "#333333", # dark grey
      ),
      # grid look
      panel.grid.minor = element_line(
        linetype = "dashed",
        linewidth = 0.15,
        color = "#999999"
      ),
      panel.grid.major = element_line(
        linetype = "dashed",
        linewidth = 0.15,
        color = "#999999"
      ),
      plot.background = element_rect(
        fill = "white", color = NA
      )
      
    )
}
