library(shiny)

shinyUI(fluidPage(
  tags$head(tags$style(HTML('
    body { background: #f3f6f7; color: #203342; }
    .well, .panel { background: white; border: 1px solid #dce5e8; }
    .well { border-radius: 12px; }
    .metric { background: #e8f4f3; border-left: 5px solid #087f82;
              border-radius: 8px; padding: 14px; margin-bottom: 12px; }
    .metric h3 { margin: 0 0 5px; font-size: 15px; }
    .metric .shiny-text-output { font-size: 25px; font-weight: bold; }
    .intro { color: #526875; margin-bottom: 20px; }
    .nav-tabs { margin-bottom: 18px; }
  '))),
  titlePanel('FuelSmart | Compare your driving costs'),
  p(class = 'intro', 'A simple annual fuel-cost calculator for two cars or driving scenarios.'),
  sidebarLayout(
    sidebarPanel(
      h4('Your driving assumptions'),
      sliderInput('distance', 'Annual distance (km)', min = 1000, max = 50000,
                  value = 15000, step = 500, sep = ','),
      sliderInput('current', 'Current consumption (L/100 km)', min = 2, max = 15,
                  value = 7, step = 0.1),
      sliderInput('alternative', 'Alternative consumption (L/100 km)', min = 2,
                  max = 15, value = 5, step = 0.1),
      numericInput('price', 'Fuel price (EUR per litre)', value = 1.80,
                   min = 0.01, max = 10, step = 0.05),
      helpText('Change any input to update the results automatically.')
    ),
    mainPanel(tabsetPanel(
      tabPanel('Results',
        fluidRow(
          column(4, div(class = 'metric', h3('Current annual cost'), textOutput('currentCost'))),
          column(4, div(class = 'metric', h3('Alternative annual cost'), textOutput('alternativeCost'))),
          column(4, div(class = 'metric', h3('Annual savings'), textOutput('savings')))
        ),
        plotOutput('comparison', height = '300px'),
        h4('Detailed breakdown'), tableOutput('breakdown'),
        textOutput('interpretation'),
        p(class = 'intro', 'Estimates assume a constant fuel price and annual distance for both scenarios.')
      ),
      tabPanel('How to use',
        h3('Getting started'),
        tags$ol(
          tags$li('Choose the number of kilometres you expect to drive in one year.'),
          tags$li('Enter your current and alternative fuel consumption. Lower L/100 km means less fuel is used.'),
          tags$li('Enter the fuel price in euros per litre (between 0.01 and 10).'),
          tags$li('Open Results. The cost, savings, chart and breakdown update automatically as you edit the inputs.')
        ),
        h4('Example'),
        p('At 15,000 km per year, 7 versus 5 L/100 km and EUR 1.80 per litre, annual costs are EUR 1,890 and EUR 1,350. The alternative saves EUR 540 per year.'),
        h4('How the calculation works'),
        p('Annual litres = distance x consumption / 100. Annual cost = annual litres x price. Savings = current annual cost minus alternative annual cost.'),
        p('Positive savings mean the alternative is cheaper. Negative savings mean it is more expensive.'),
        h4('Limitations'),
        p('This is a scenario calculator, not a forecast. It excludes maintenance, purchase price, insurance and changes in fuel price. Both scenarios use the same fuel price and distance.')
      )
    ))
  ),
  tags$hr(), p(class = 'intro', 'Developing Data Products | Coursera | Built with R and Shiny')
))
