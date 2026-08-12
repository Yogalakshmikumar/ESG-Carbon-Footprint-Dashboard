# Read saved data
data <- read.csv("data/carbon_footprint.csv")

# Latest record
latest <- tail(data, 1)

# Total Carbon Emission
total <- latest$Total_CO2

cat("====================================\n")
cat("        ESG REPORT\n")
cat("====================================\n")

cat("Total Carbon Footprint:", total, "kg CO2/month\n\n")

# ESG Rating
if (total <= 100) {
  
  cat("ESG Rating : LOW 🟢\n\n")
  
  cat("Suggestions:\n")
  cat("- Maintain your current lifestyle.\n")
  cat("- Continue saving electricity.\n")
  cat("- Use renewable energy whenever possible.\n")
  
} else if (total <= 250) {
  
  cat("ESG Rating : MODERATE 🟡\n\n")
  
  cat("Suggestions:\n")
  cat("- Reduce electricity consumption.\n")
  cat("- Use public transport.\n")
  cat("- Reduce fuel usage.\n")
  
} else {
  
  cat("ESG Rating : HIGH 🔴\n\n")
  
  cat("Suggestions:\n")
  cat("- Switch to renewable energy.\n")
  cat("- Use electric vehicles.\n")
  cat("- Practice recycling and waste management.\n")
  cat("- Reduce unnecessary electricity usage.\n")
}