# =====================================
# ESG Carbon Footprint Dashboard
# =====================================

cat("====================================\n")
cat(" ESG Carbon Footprint Dashboard\n")
cat("====================================\n\n")

# User Name
name <- readline(prompt = "Enter your name: ")

# Electricity Usage
repeat {
  electricity <- suppressWarnings(as.numeric(readline(prompt = "Enter electricity usage (kWh/month): ")))
  if (!is.na(electricity) && electricity >= 0) break
  cat("Please enter a valid number.\n")
}

# Travel Distance
repeat {
  travel <- suppressWarnings(as.numeric(readline(prompt = "Enter travel distance (km/month): ")))
  if (!is.na(travel) && travel >= 0) break
  cat("Please enter a valid number.\n")
}

# Fuel Type
fuel <- tolower(readline(prompt = "Enter fuel type (Petrol/Diesel/Electric): "))

# Waste Generated
repeat {
  waste <- suppressWarnings(as.numeric(readline(prompt = "Enter waste generated (kg/month): ")))
  if (!is.na(waste) && waste >= 0) break
  cat("Please enter a valid number.\n")
}

# Display User Details
cat("\n========== USER DETAILS ==========\n")
cat("Name        :", name, "\n")
cat("Electricity :", electricity, "kWh\n")
cat("Travel      :", travel, "km\n")
cat("Fuel Type   :", fuel, "\n")
cat("Waste       :", waste, "kg\n")

# Carbon Footprint Calculation

# Electricity
electricity_emission <- electricity * 0.82

# Travel
if (fuel == "petrol") {
  travel_emission <- travel * 0.192
} else if (fuel == "diesel") {
  travel_emission <- travel * 0.171
} else if (fuel == "electric") {
  travel_emission <- travel * 0.05
} else {
  travel_emission <- 0
  cat("\nInvalid fuel type. Travel emission considered as 0.\n")
}

# Waste
waste_emission <- waste * 0.57

# Total
total_emission <- electricity_emission + travel_emission + waste_emission

# Results
cat("\n========== CARBON FOOTPRINT ==========\n")
cat("Electricity Emission :", round(electricity_emission, 2), "kg CO2\n")
cat("Travel Emission      :", round(travel_emission, 2), "kg CO2\n")
cat("Waste Emission       :", round(waste_emission, 2), "kg CO2\n")
cat("--------------------------------------\n")
cat("Total Carbon Footprint :", round(total_emission, 2), "kg CO2/month\n")
cat("======================================\n")
# =====================================
# Save Data to CSV File
# =====================================

user_data <- data.frame(
  Name = name,
  Electricity_kWh = electricity,
  Travel_km = travel,
  Fuel = fuel,
  Waste_kg = waste,
  Electricity_CO2 = round(electricity_emission, 2),
  Travel_CO2 = round(travel_emission, 2),
  Waste_CO2 = round(waste_emission, 2),
  Total_CO2 = round(total_emission, 2)
)

# Check if the file already exists
if (file.exists("data/carbon_footprint.csv")) {
  
  old_data <- read.csv("data/carbon_footprint.csv")
  
  all_data <- rbind(old_data, user_data)
  
  write.csv(all_data,
            "data/carbon_footprint.csv",
            row.names = FALSE)
  
} else {
  
  write.csv(user_data,
            "data/carbon_footprint.csv",
            row.names = FALSE)
  
}

cat("\nData saved successfully!\n")
