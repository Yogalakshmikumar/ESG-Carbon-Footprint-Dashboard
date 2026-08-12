# Read the saved data
data <- read.csv("data/carbon_footprint.csv")

# Take the latest record
latest <- tail(data, 1)

# Create emission values
emissions <- c(
  latest$Electricity_CO2,
  latest$Travel_CO2,
  latest$Waste_CO2
)

# Labels
categories <- c(
  "Electricity",
  "Travel",
  "Waste"
)

# Draw Bar Chart
barplot(
  emissions,
  names.arg = categories,
  main = "Carbon Emissions by Source",
  xlab = "Emission Source",
  ylab = "kg CO2",
  col = c("orange", "skyblue", "green")
)