# Read the saved data
data <- read.csv("data/carbon_footprint.csv")

# Take the latest record
latest <- tail(data, 1)

# Emission values
emissions <- c(
  latest$Electricity_CO2,
  latest$Travel_CO2,
  latest$Waste_CO2
)

# Labels
labels <- c(
  "Electricity",
  "Travel",
  "Waste"
)

# Create Pie Chart
pie(
  emissions,
  labels = labels,
  main = "Carbon Emission Distribution",
  col = c("orange", "skyblue", "green")
)