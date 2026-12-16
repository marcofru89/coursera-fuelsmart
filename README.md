# FuelSmart

A Shiny app for comparing annual fuel costs, with a reproducible five-slide Slidify pitch.

## Run the application

Install `shiny` and `rsconnect` in R. From the project root run `shiny::runApp("app")`.
The app includes its own How to use tab. To publish, configure your shinyapps.io account in rsconnect, then run `rsconnect::deployApp(appDir = "app", appName = "fuelsmart")`.
Never commit deployment tokens or secrets.

## Build the pitch

Install `remotes`, then `remotes::install_github("ramnathv/slidify")` and `remotes::install_github("ramnathv/slidifyLibraries")`.
In R set the working directory to `pitch`, then run `slidify::slidify("index.Rmd")`.
Publish the generated HTML and its dependencies together on GitHub Pages (gh-pages branch, root, with .nojekyll).
The deck has one automatically generated title slide and four content slides. The example on slide four is calculated by R.

## Example

15,000 km/year, 7 vs 5 L/100 km, EUR 1.80/litre: EUR 1,890 vs EUR 1,350; EUR 540 annual savings.
