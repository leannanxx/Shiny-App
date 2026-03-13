#
# This is the user-interface definition of a Shiny web application. You can
# run the application by clicking 'Run App' above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)

# Define UI for application that draws a histogram
fluidPage(

    # Application title
    titlePanel("My first shiny app"),

    # Sidebar with a slider input for number of bins
    sidebarLayout(
        sidebarPanel(
          h3("Enter here:"),
            sliderInput("bins",
                        "Number of bins:",
                        min = 1,
                        max = 50,
                        value = 30)
        ),

        # Show a plot of the generated distribution
        mainPanel(
          tabsetPanel(type = "tabs", 
                  tabPanel("Documentation",
                              h2("Documentation"),
                              h5("This Shiny App is designed to give an impression of the distribution of life satisfaction.
                                  To display the histogram with a specific level of detail (i.e. number of bins), adjust the slider on the left accordingly. 
                                  Then select the tab 'Histogram'."),
                           br(), textOutput("out1")),
                  tabPanel("Histogram", br(), plotOutput("distPlot")),
        )
    )
))
