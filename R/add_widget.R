#' Add widget to markdown
#'
#' @param x widget
#' @param name filename
#' @param title accessible name of the embedded widget
#' @param height iframe height
add_widget <- function(x, name, title, height = "500px") {
  name <- paste0(name, "_widget.html")
  withr::with_dir(
    ".",
    htmlwidgets::saveWidget(x, name, selfcontained = TRUE)
  )

  htmltools::tags$iframe(
    src = name,
    title = title,
    width = "100%",
    height = height
  )
}
