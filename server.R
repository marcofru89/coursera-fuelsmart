library(shiny)

shinyServer(function(input, output, session) {
  results <- reactive({
    req(input$distance, input$current, input$alternative, input$price)
    validate(need(is.finite(input$price) && input$price >= 0.01 && input$price <= 10,
                  'Enter a fuel price between EUR 0.01 and EUR 10.'))
    litres <- input$distance * c(input$current, input$alternative) / 100
    costs <- litres * input$price
    list(litres = litres, costs = costs, savings = costs[1] - costs[2])
  })

  money <- function(x) paste0(ifelse(x < 0, '-EUR ', 'EUR '),
                             formatC(abs(x), format = 'f', digits = 2, big.mark = ','))
  output$currentCost <- renderText(money(results()$costs[1]))
  output$alternativeCost <- renderText(money(results()$costs[2]))
  output$savings <- renderText(money(results()$savings))

  output$comparison <- renderPlot({
    costs <- results()$costs
    par(mar = c(4, 5, 2, 1), col.axis = '#203342', col.lab = '#203342')
    pos <- barplot(costs, names.arg = c('Current', 'Alternative'),
                   col = c('#456778', '#087f82'), border = NA,
                   ylim = c(0, max(costs) * 1.25), ylab = 'Annual fuel cost (EUR)',
                   las = 1)
    text(pos, costs, labels = money(costs), pos = 3, cex = 0.9)
  })

  output$breakdown <- renderTable({
    r <- results()
    data.frame(Scenario = c('Current', 'Alternative'),
               `Litres / year` = round(r$litres, 1),
               `Cost / month (EUR)` = round(r$costs / 12, 2),
               `Cost / year (EUR)` = round(r$costs, 2), check.names = FALSE)
  }, digits = 2, striped = TRUE, spacing = 's')

  output$interpretation <- renderText({
    s <- results()$savings
    if (s > 0) paste('The alternative saves', money(s), 'per year.')
    else if (s < 0) paste('The alternative costs', money(abs(s)), 'more per year.')
    else 'Both scenarios have the same annual fuel cost.'
  })
})
