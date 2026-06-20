# CSE2DV Assessment Shiny App Template
# Replace all placeholder content with your own work.
# This template provides the required structure only.

library(shiny)
library(bslib)
library(DT)
library(ggplot2)
library(dplyr)

# -------------------------------------------------------------------------
# Placeholder data
# Replace these with your own processed datasets.
# Do not keep the example values in your submission.
# -------------------------------------------------------------------------

placeholder_summary <- tibble::tibble(
  item = c("Placeholder A", "Placeholder B", "Placeholder C"),
  value = c(1, 2, 3)
)

placeholder_table <- tibble::tibble(
  column_1 = c("Replace", "these", "rows"),
  column_2 = c("with", "your", "work"),
  notes = c("Add your explanation", "Add your evidence", "Add your decision")
)

# -------------------------------------------------------------------------
# UI
# -------------------------------------------------------------------------

ui <- page_navbar(
  title = "Replace with Your App Title",
  theme = bs_theme(version = 5, bootswatch = "flatly"),

  nav_panel(
    "1. Public Presentation",
    layout_sidebar(
      sidebar = sidebar(
        h4("Controls"),
        selectInput(
          "example_choice",
          "Replace with your own filter",
          choices = c("Option 1", "Option 2", "Option 3")
        ),
        helpText("Replace these controls with meaningful inputs for your app.")
      ),

      card(
        card_header("Presentation purpose"),
        p("Replace this text with a public-friendly introduction to your presentation.")
      ),

      card(
        card_header("Main visualisation 1"),
        plotOutput("placeholder_plot", height = "320px")
      ),

      card(
        card_header("Main visualisation 2"),
        p("Replace this section with another chart, map, table, or interactive output.")
      ),

      card(
        card_header("Main visualisation 3"),
        p("Replace this section with another chart, map, table, or interactive output.")
      ),

      card(
        card_header("Key findings"),
        tags$ul(
          tags$li("Replace with a finding supported by your data."),
          tags$li("Replace with another finding supported by your data."),
          tags$li("Replace with a short note about interpretation or limitation.")
        )
      )
    )
  ),

  nav_panel(
    "2. Purpose and Design",
    card(
      card_header("Narrative and purpose"),
      p("Replace with your purpose, target audience, and presentation narrative.")
    ),

    card(
      card_header("Task abstraction"),
      p("Replace the table below with your own action-target pairs."),
      DTOutput("task_abstraction_table")
    ),

    card(
      card_header("Selected visual idioms"),
      p("Replace the table below with your selected idioms and justification."),
      DTOutput("idiom_table")
    )
  ),

  nav_panel(
    "3. Raw Data",
    card(
      card_header("Raw data list"),
      p("List the raw datasets you used. Include provided data and externally obtained data where relevant."),
      DTOutput("raw_data_table")
    ),

    card(
      card_header("Raw data explanation"),
      p("Explain the role, scope, and key columns of each dataset in your own words.")
    )
  ),

  nav_panel(
    "4. Preprocessing Issues",
    card(
      card_header("Issues found and decisions made"),
      p("Summarise anomalies, unusual values, inconsistencies, or data structure issues found during preprocessing."),
      DTOutput("preprocessing_table")
    ),

    card(
      card_header("Evidence and remarks"),
      p("Add selected outputs, screenshots, tables, or explanations that show how you checked and handled the issues.")
    )
  ),

  nav_panel(
    "5. Processed Data",
    card(
      card_header("Processed data list"),
      p("List the processed tables used in your app and explain what each table is used for."),
      DTOutput("processed_table_list")
    ),

    card(
      card_header("Main processed table"),
      p("Show your main processed table or a suitable sample of it."),
      DTOutput("main_processed_table")
    )
  ),

  nav_panel(
    "6. Student Credit",
    card(
      card_header("Student information"),
      tags$p(strong("Student name:"), " Replace with your name"),
      tags$p(strong("Student ID:"), " Replace with your student ID"),
      tags$p(strong("Subject code:"), " Replace with subject code"),
      tags$p(strong("App title:"), " Replace with your app title")
    ),

    card(
      card_header("Individual work statement"),
      p("Replace with your individual work statement.")
    ),

    card(
      card_header("Data acknowledgement"),
      p("Replace with acknowledgements for the data sources you used.")
    ),

    card(
      card_header("AI use declaration"),
      p("Replace with your AI use declaration, if applicable. If you did not use AI, state that clearly.")
    )
  )
)

# -------------------------------------------------------------------------
# Server
# -------------------------------------------------------------------------

server <- function(input, output, session) {

  output$placeholder_plot <- renderPlot({
    ggplot(placeholder_summary, aes(x = item, y = value)) +
      geom_col() +
      labs(
        title = "Placeholder chart",
        subtitle = "Replace this with your own chart or map",
        x = "Replace x-axis label",
        y = "Replace y-axis label"
      ) +
      theme_minimal()
  })

  output$task_abstraction_table <- renderDT({
    tibble::tibble(
      action = c("Replace", "Replace", "Replace"),
      target = c("Replace", "Replace", "Replace"),
      reason = c("Replace", "Replace", "Replace")
    )
  })

  output$idiom_table <- renderDT({
    tibble::tibble(
      visual_idiom = c("Replace", "Replace", "Replace"),
      intended_use = c("Replace", "Replace", "Replace"),
      justification = c("Replace", "Replace", "Replace")
    )
  })

  output$raw_data_table <- renderDT({
    tibble::tibble(
      dataset_name = c("Replace", "Replace", "Replace"),
      source = c("Replace", "Replace", "Replace"),
      role_in_project = c("Replace", "Replace", "Replace")
    )
  })

  output$preprocessing_table <- renderDT({
    tibble::tibble(
      issue_or_anomaly = c("Replace", "Replace", "Replace"),
      evidence_or_check = c("Replace", "Replace", "Replace"),
      action_taken = c("Replace", "Replace", "Replace"),
      reason = c("Replace", "Replace", "Replace")
    )
  })

  output$processed_table_list <- renderDT({
    tibble::tibble(
      table_name = c("Replace", "Replace", "Replace"),
      purpose = c("Replace", "Replace", "Replace"),
      used_in_tab_or_chart = c("Replace", "Replace", "Replace")
    )
  })

  output$main_processed_table <- renderDT({
    placeholder_table
  })
}

shinyApp(ui, server)
