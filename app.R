library(shiny)

# ==========================
# USER INTERFACE
# ==========================

ui <- fluidPage(
  
  titlePanel("🌍 ESG Carbon Footprint Dashboard"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      textInput("name", "Enter Your Name"),
      
      numericInput(
        "electricity",
        "Electricity Usage (kWh/month)",
        value = 0,
        min = 0
      ),
      
      numericInput(
        "travel",
        "Travel Distance (km/month)",
        value = 0,
        min = 0
      ),
      
      selectInput(
        "fuel",
        "Fuel Type",
        choices = c("Petrol", "Diesel", "Electric")
      ),
      
      numericInput(
        "waste",
        "Waste Generated (kg/month)",
        value = 0,
        min = 0
      ),
      
      actionButton("calculate", "Calculate")
      
    ),
    
    mainPanel(
      
      h3("Carbon Footprint Report"),
      
      verbatimTextOutput("result"),
      
      hr(),
      
      h3("Bar Chart"),
      
      plotOutput("barPlot", height = "350px"),
      
      hr(),
      
      h3("Pie Chart"),
      
      plotOutput("piePlot", height = "350px")
      
    )
    
  )
  
)

# ==========================
# SERVER
# ==========================

server <- function(input, output) {
  
  values <- reactiveValues(
    
    electricity = 0,
    travel = 0,
    waste = 0,
    total = 0
    
  )
  
  observeEvent(input$calculate, {
    
    electricity_emission <- input$electricity * 0.82
    
    if(input$fuel == "Petrol"){
      
      travel_emission <- input$travel * 0.192
      
    }else if(input$fuel == "Diesel"){
      
      travel_emission <- input$travel * 0.171
      
    }else{
      
      travel_emission <- input$travel * 0.05
      
    }
    
    waste_emission <- input$waste * 0.57
    
    total <- electricity_emission +
      travel_emission +
      waste_emission
    # ==========================
    # ESG Rating
    # ==========================
    
    if (total <= 100) {
      
      rating <- "🟢 LOW"
      
      suggestion <- paste(
        "• Maintain your eco-friendly lifestyle",
        "\n• Continue saving electricity",
        "\n• Use renewable energy whenever possible"
      )
      
    } else if (total <= 250) {
      
      rating <- "🟡 MODERATE"
      
      suggestion <- paste(
        "• Reduce electricity usage",
        "\n• Use public transport",
        "\n• Reduce fuel consumption"
      )
      
    } else {
      
      rating <- "🔴 HIGH"
      
      suggestion <- paste(
        "• Switch to renewable energy",
        "\n• Use electric vehicles",
        "\n• Recycle household waste",
        "\n• Reduce electricity usage"
      )
      
    }
    
    # Store values
    
    values$electricity <- electricity_emission
    values$travel <- travel_emission
    values$waste <- waste_emission
    values$total <- total
    
    # ==========================
    # Save Data to CSV
    # ==========================
    
    user_data <- data.frame(
      
      Name = input$name,
      Electricity_kWh = input$electricity,
      Travel_km = input$travel,
      Fuel = input$fuel,
      Waste_kg = input$waste,
      Electricity_CO2 = round(electricity_emission, 2),
      Travel_CO2 = round(travel_emission, 2),
      Waste_CO2 = round(waste_emission, 2),
      Total_CO2 = round(total, 2)
      
    )
    
    if (file.exists("data/carbon_footprint.csv")) {
      
      old_data <- read.csv("data/carbon_footprint.csv")
      
      all_data <- rbind(old_data, user_data)
      
      write.csv(
        all_data,
        "data/carbon_footprint.csv",
        row.names = FALSE
      )
      
    } else {
      
      write.csv(
        user_data,
        "data/carbon_footprint.csv",
        row.names = FALSE
      )
      
    }
    
    # ==========================
    # Display Result
    # ==========================
    
    output$result <- renderText({
      
      paste(
        
        "Name:", input$name,
        
        "\n\nElectricity Emission:",
        round(electricity_emission, 2), "kg CO2",
        
        "\nTravel Emission:",
        round(travel_emission, 2), "kg CO2",
        
        "\nWaste Emission:",
        round(waste_emission, 2), "kg CO2",
        
        "\n--------------------------------",
        
        "\nTotal Carbon Footprint:",
        round(total, 2), "kg CO2/month",
        
        "\n\nESG Rating:",
        rating,
        
        "\n\nRecommendations:\n",
        suggestion
        
      )
      
    })
    
  })
  # ==========================
  # Bar Chart
  # ==========================
  
  output$barPlot <- renderPlot({
    
    emissions <- c(
      values$electricity,
      values$travel,
      values$waste
    )
    
    # Show message before Calculate is clicked
    if (sum(emissions) == 0) {
      
      plot.new()
      text(
        0.5,
        0.5,
        "Click 'Calculate' to generate the Bar Chart",
        cex = 1.2
      )
      
    } else {
      
      barplot(
        emissions,
        names.arg = c(
          "Electricity",
          "Travel",
          "Waste"
        ),
        col = c(
          "orange",
          "skyblue",
          "green"
        ),
        main = "Carbon Emissions by Source",
        ylab = "kg CO2"
      )
      
    }
    
  })
  
  # ==========================
  # Pie Chart
  # ==========================
  
  output$piePlot <- renderPlot({
    
    emissions <- c(
      values$electricity,
      values$travel,
      values$waste
    )
    
    # Show message before Calculate is clicked
    if (sum(emissions) == 0) {
      
      plot.new()
      text(
        0.5,
        0.5,
        "Click 'Calculate' to generate the Pie Chart",
        cex = 1.2
      )
      
    } else {
      
      pie(
        emissions,
        labels = c(
          "Electricity",
          "Travel",
          "Waste"
        ),
        col = c(
          "orange",
          "skyblue",
          "green"
        ),
        main = "Carbon Emission Distribution"
      )
      
    }
    
  })
  
}

# ==========================
# Run the App
# ==========================

shinyApp(ui = ui, server = server)