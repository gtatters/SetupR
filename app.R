# =========================================================
# Shiny App: Set Up R and RStudio
# Rebuilt from an older learnr tutorial so it can be exported
# with Shinylive and hosted on GitHub Pages.
# Requires: shiny only (base R graphics, no other packages)
#
# Images: place the RStudio screenshots in a folder called
# "www" next to this file (www/Rstudio.jpg, etc.)
# =========================================================

library(shiny)


# ---------------------------------------------------------
# Helper: base-R plot rendered as a PNG image
# (renderImage avoids blank plots in Safari with Shinylive)
# ---------------------------------------------------------
render_base <- function(expr, width = 800, height = 450, res = 110,
                        alt = "Plot") {
  expr <- substitute(expr)
  env  <- parent.frame()
  renderImage({
    f <- tempfile(fileext = ".png")
    png(f, width = width, height = height, res = res)
    tryCatch(eval(expr, env), finally = dev.off())
    list(src = f, contentType = "image/png", alt = alt,
         style = "max-width: 100%; height: auto;")
  }, deleteFile = TRUE)
}


# ---------------------------------------------------------
# Quiz questions
# Each question: id, text, type ("single" or "multiple"),
# choices, correct (index or indices), msgs (one message per
# choice, "" for none)
# ---------------------------------------------------------
quiz_bank <- list(
  
  # ---- Welcome checklist ----
  welcome = list(
    list(id = "q_welcome",
         text = "Check all that you have NOT done:",
         type = "multiple",
         choices = c("installed R on my computer",
                     "installed the RStudio IDE",
                     "installed the tidyverse R package",
                     "None of the above. I've done them all."),
         correct = 4,
         msgs = c("See the <b>Install R</b> tab.",
                  "See the <b>Install RStudio</b> tab.",
                  "See the <b>Install Packages</b> tab.",
                  "You can skip this tutorial!"),
         wrong_intro = "This tutorial is here to help! To get set up, read:")
  ),
  
  # ---- Install R ----
  r = list(
    list(id = "q_r1",
         text = "Is R free to download and use?",
         type = "single",
         choices = c("Yes!", "No."),
         correct = 1,
         msgs = c(paste("R is free <i>and</i> open source, which means that anyone",
                        "can read, use, and copy the source code of the R language."),
                  "")),
    list(id = "q_r2",
         text = "Where do you download R?",
         type = "single",
         choices = c("posit.co/download/rstudio-desktop",
                     "cloud.r-project.org",
                     "www.r-project.org",
                     "www.r.com"),
         correct = 2,
         msgs = c("That is where you download RStudio, not R.",
                  paste("You can also download R from",
                        "<a href='https://cran.r-project.org' target='_blank'>cran.r-project.org</a>."),
                  paste("Good try, but not exactly. www.r-project.org does not",
                        "provide a download link itself, but it does link to the",
                        "download sites."),
                  "")),
    list(id = "q_r3",
         text = "How often should you update R?",
         type = "single",
         choices = c("Every time you use it",
                     "About once a year",
                     "Never"),
         correct = 2,
         msgs = c("This will be too often unless you use R very rarely!",
                  paste("A new version of R is released about once a year.",
                        "Update sooner if you encounter a bug that you cannot explain."),
                  paste("A new version of R is released about once a year.",
                        "Newer versions are faster and have fewer unexpected behaviours,",
                        "and new packages may require them.")))
  ),
  
  # ---- Install RStudio ----
  rstudio = list(
    list(id = "q_rs1",
         text = "What is the RStudio IDE?",
         type = "single",
         choices = c("An application that makes it easier to use R.",
                     "An application that lets you use R without writing any code.",
                     "A spreadsheet program like Microsoft Excel.",
                     "Another name for R."),
         correct = 1,
         msgs = c(paste("RStudio organizes your workspace and makes it easier to",
                        "write, use, debug, and save R code."),
                  paste("And thank goodness! Code provides a reproducible record of",
                        "your work, which is essential for science."),
                  "",
                  paste("R and RStudio are two separate things. R is a language, like",
                        "English. RStudio is a program that helps you use the language,",
                        "a bit like how a word processor helps you write in English."))),
    list(id = "q_rs2",
         text = "Is the RStudio IDE free to download and use?",
         type = "single",
         choices = c("Yes!", "No."),
         correct = 1,
         msgs = rep(paste("Like R, the RStudio Desktop open-source edition is free.",
                          "There are paid professional versions with extra features,",
                          "but you will not need them in this course."), 2)),
    list(id = "q_rs3",
         text = "Where do you download RStudio?",
         type = "single",
         choices = c("posit.co/download/rstudio-desktop",
                     "cloud.r-project.org",
                     "www.r-project.org",
                     "cran.rstudio.org"),
         correct = 1,
         msgs = c(paste("RStudio is made by Posit (the company was called RStudio",
                        "until 2022). Download the free RStudio Desktop."),
                  "This is where you download R, not RStudio.",
                  "",
                  "")),
    list(id = "q_rs4",
         text = "Do you need to install R if you already have RStudio?",
         type = "single",
         choices = c("Yes.", "No."),
         correct = 1,
         msgs = c("RStudio needs R underneath it to do any of the actual work.",
                  "R does not come with RStudio; you need to install R separately."))
  ),
  
  # ---- Install Packages ----
  packages = list(
    list(id = "q_p1",
         text = "What command do you use to install packages?",
         type = "single",
         choices = c("library()",
                     "install.packages()",
                     "install_packages()",
                     paste("There is no command. You must visit cran.r-project.org",
                           "and download packages manually.")),
         correct = 2,
         msgs = c(paste("<code>library()</code> loads a package that is already",
                        "installed, so you can use it in this session."),
                  "",
                  "Close, but R uses a dot here, not an underscore.",
                  paste("R makes it easy to download packages. You connect to the",
                        "internet and run one of the commands above."))),
    list(id = "q_p2",
         text = "How often do you need to install a package on your computer?",
         type = "single",
         choices = c("Every time you restart R",
                     "Every time you restart your computer",
                     "Only once. Afterwards, R can find it on your hard drive as needed.",
                     "Never, as long as you are connected to the internet."),
         correct = 3,
         msgs = c(paste("You need to <i>load</i> it with <code>library()</code> each",
                        "time you restart R, but you only <i>install</i> it once."),
                  "",
                  paste("You will need to reinstall packages after a major update of R,",
                        "though."),
                  paste("This could be true if you use R through a cloud service.",
                        "If you use R on your own computer, you need to install each",
                        "package that you use."))),
    list(id = "q_p3",
         text = "What is the tidyverse?",
         type = "single",
         choices = c(paste("A collection of packages that work well together and",
                           "provide tools for common data science tasks."),
                     "A word processing program for R",
                     "A code style that reads like poetry",
                     "An alternate universe where everyone is an R programmer."),
         correct = 1,
         msgs = c(paste("You can install all of the tidyverse packages at once with",
                        "<code>install.packages(\"tidyverse\")</code>."),
                  "", "", ""))
  )
)


# ---------------------------------------------------------
# UI builders
# ---------------------------------------------------------

# One question card. Choices are plain text (no HTML), and each
# card is called explicitly in the UI rather than built with lapply();
# this simpler structure loads reliably in Safari under Shinylive.
quiz_card <- function(q) {
  input_ui <- if (q$type == "multiple") {
    checkboxGroupInput(q$id, NULL,
                       choices = setNames(as.character(seq_along(q$choices)),
                                          q$choices),
                       width = "100%")
  } else {
    radioButtons(q$id, NULL,
                 choices = setNames(as.character(seq_along(q$choices)),
                                    q$choices),
                 selected = character(0),
                 width = "100%")
  }
  div(class = "quiz-card",
      p(strong(q$text)),
      input_ui,
      actionButton(paste0(q$id, "_check"), "Submit Answer", class = "quiz-btn"),
      uiOutput(paste0(q$id, "_fb"))
  )
}

# Caption above a group of questions
quiz_caption <- function(text) h4(text, class = "quiz-caption")

# Video link card (opens on vimeo.com in a new tab; avoids
# embedding restrictions set by the video owner)
video_ui <- function(vimeo_id, note = NULL) {
  tagList(
    tags$a(
      href = paste0("https://vimeo.com/", vimeo_id),
      target = "_blank",
      style = "display:block;
               background-color:#569BBD;
               color:white;
               text-decoration:none;
               padding:16px 20px;
               border-radius:8px;
               font-size:18px;
               margin-bottom:6px;",
      "\u25B6  Watch the video (opens in a new tab)"
    ),
    if (!is.null(note)) p(class = "video-note", note)
  )
}

# Screenshot with a caption box
screenshot_ui <- function(file, alt) {
  div(class = "shot",
      tags$img(src = file, alt = alt))
}

# Grey explanation panel (same look as other apps)
info_box <- function(...) {
  tags$div(
    style = "background-color:#f9f9f9;
             padding:12px 16px;
             border-radius:6px;
             border:1px solid #ddd;
             margin-top:10px;
             margin-bottom:10px;",
    ...
  )
}

video_age_note <- paste("These videos were recorded a few years ago, so the",
                        "websites look a little different now. The steps are the same.")


# ---------------------------------------------------------
# UI
# ---------------------------------------------------------
ui <- fluidPage(
  
  tags$head(
    tags$style(HTML("
      body { font-size: 16px; }
      .quiz-card {
        background-color: #f7f7f7;
        padding: 14px 18px;
        border-radius: 8px;
        border: 1px solid #ddd;
        margin-bottom: 14px;
      }
      .quiz-card .radio label,
      .quiz-card .checkbox label { font-size: 16px; }
      .quiz-caption { color: #009499; margin-top: 18px; }
      .quiz-btn, #new_numbers {
        background-color: #569BBD;
        color: white;
        border: none;
        padding: 6px 12px;
        margin-top: 4px;
        margin-bottom: 6px;
        font-size: 14px;
      }
      .quiz-btn:hover, #new_numbers:hover {
        background-color: #3E7C99;
        color: white;
      }
      .quiz-btn:active, #new_numbers:active { transform: scale(0.97); }
      .fb-correct {
        background-color: #e8f5e9;
        border-left: 5px solid #2e7d32;
        padding: 8px 12px;
        border-radius: 4px;
        margin-top: 8px;
      }
      .fb-wrong {
        background-color: #fdf0e7;
        border-left: 5px solid #E07B39;
        padding: 8px 12px;
        border-radius: 4px;
        margin-top: 8px;
      }
      .video-wrap {
        position: relative;
        padding-bottom: 56.25%;
        height: 0;
        overflow: hidden;
        border-radius: 6px;
        margin-bottom: 6px;
      }
      .video-wrap iframe {
        position: absolute;
        top: 0; left: 0;
        width: 100%; height: 100%;
      }
      .video-note { font-size: 90%; color: #666; font-style: italic; }
      .shot img {
        max-width: 100%;
        height: auto;
        border: 1px solid #ddd;
        border-radius: 6px;
        margin: 10px 0;
      }
      pre.code-box {
        background-color: #f0f0f0;
        border: 1px solid #ccc;
        border-radius: 4px;
        padding: 8px 12px;
        font-size: 95%;
        white-space: pre-wrap;
      }
      pre.out-box {
        background-color: #ffffff;
        border: 1px solid #ccc;
        border-radius: 4px;
        padding: 8px 12px;
        font-size: 95%;
      }
      .tab-content { padding-top: 12px; }
    "))
  ),
  
  titlePanel("Set Up R and RStudio"),
  
  fluidRow(
    column(
      width = 10, offset = 1,
      
      tabsetPanel(
        id = "main_tabs",
        
        # ==================== WELCOME ====================
        tabPanel(
          "1. Welcome",
          h3("Outline"),
          p("This tutorial will help you set up your computer to use R.",
            "It is for you if you need to:"),
          tags$ul(
            tags$li("Install R on your computer"),
            tags$li("Install the RStudio IDE"),
            tags$li("Install the ", tags$code("tidyverse"), " R package")
          ),
          p("You can skip this tutorial if you've already done these things."),
          h3("Is this tutorial for you?"),
          p("Do you need to work through the tutorial? Take the quiz below to find out."),
          quiz_card(quiz_bank$welcome[[1]])
        ),
        
        # ==================== INSTALL R ====================
        tabPanel(
          "2. Install R",
          h3("How to install R"),
          video_ui("1062299186"),
          info_box(
            p("Download R from ",
              tags$a(href = "https://cloud.r-project.org", target = "_blank",
                     "cloud.r-project.org"),
              ". Choose the version for your computer (Windows, macOS, or Linux)",
              " and run the installer, accepting the default settings."),
            p(style = "margin-bottom:0;",
              "Mac users: pick the version that matches your chip.",
              " Newer Macs (M1 or later) use the ", tags$em("arm64"),
              " version; older Intel Macs use the ", tags$em("x86_64"), " version.")
          ),
          quiz_caption("Test your knowledge: Install R"),
          quiz_card(quiz_bank$r[[1]]),
          quiz_card(quiz_bank$r[[2]]),
          quiz_card(quiz_bank$r[[3]])
        ),
        
        # ==================== INSTALL RSTUDIO ====================
        tabPanel(
          "3. Install RStudio",
          h3("How to install RStudio"),
          p("RStudio is an Integrated Development Environment (IDE) for R.",
            "What does that mean? If you think of R as a language, which it is,",
            "you can think of RStudio as a program that helps you write and work",
            "in the language. RStudio makes programming in R much easier, and I",
            "suggest that you use it!"),
          video_ui("203516968", video_age_note),
          info_box(
            p(style = "margin-bottom:0;",
              "Install R first, then download the free RStudio Desktop from ",
              tags$a(href = "https://posit.co/download/rstudio-desktop/",
                     target = "_blank", "posit.co/download/rstudio-desktop"),
              ". (Posit is the company that makes RStudio; it was called",
              " RStudio until 2022.)")
          ),
          quiz_caption("Test your knowledge: Install RStudio"),
          quiz_card(quiz_bank$rstudio[[1]]),
          quiz_card(quiz_bank$rstudio[[2]]),
          quiz_card(quiz_bank$rstudio[[3]]),
          quiz_card(quiz_bank$rstudio[[4]])
        ),
        
        # ==================== INSTALL PACKAGES ====================
        tabPanel(
          "4. Install Packages",
          h3("How to install R packages"),
          video_ui("416743698"),
          info_box(
            p("Type this into the RStudio console and press Return",
              " (you need an internet connection):"),
            tags$pre(class = "code-box", 'install.packages("tidyverse")'),
            p(style = "margin-bottom:0;",
              "You only install a package once. Each time you start R, you load",
              " it with ", tags$code("library(tidyverse)"), ".")
          ),
          quiz_caption("Test your knowledge: Working with Packages"),
          quiz_card(quiz_bank$packages[[1]]),
          quiz_card(quiz_bank$packages[[2]]),
          quiz_card(quiz_bank$packages[[3]])
        ),
        
        # ==================== RSTUDIO TOUR ====================
        tabPanel(
          "5. RStudio Tour",
          h3("Getting started"),
          p("Basic usage of RStudio can also be found online. Here is a good",
            " YouTube introduction: ",
            tags$a(href = "https://www.youtube.com/watch?v=lVKMsaWju8w",
                   target = "_blank", "Introduction to RStudio"), "."),
          p("We will go over the basic usage of RStudio in the first lab."),
          tags$hr(),
          
          h3("Typical RStudio setup"),
          p("RStudio is an enhanced way of accessing R, so people often use the",
            " two names interchangeably. When you open RStudio you should see",
            " 3 or 4 windows (called panes). Their positions can be customised,",
            " so yours may be arranged differently."),
          screenshot_ui("Rstudio.jpg", "The RStudio window with its four panes"),
          
          radioButtons("pane", "Look more closely at one pane:",
                       choices = c("Console"             = "console",
                                   "Script"              = "script",
                                   "Files / Plots"       = "files",
                                   "Environment/History" = "env"),
                       selected = "console", inline = TRUE),
          uiOutput("pane_info")
        ),
        
        # ==================== CODE AND OUTPUT ====================
        tabPanel(
          "6. Code and Output",
          h3("Reading code in tutorials"),
          p("In tutorials like this, or on websites where you find help with R,",
            " code appears in shaded boxes in a ", tags$code("mono-spaced font"),
            ". You can copy it straight into your own script:"),
          tags$pre(class = "code-box", 'x <- "CodeWindow"\nx == "CodeWindow"'),
          p("Below each code box is the output that R should give you. Try to",
            " get the same result on your own computer:"),
          verbatimTextOutput("code_out"),
          info_box(
            p(style = "margin-bottom:0;",
              "Here R prints ", tags$b("TRUE"), ", because the value stored in",
              " ", tags$code("x"), " is exactly equal to the text \"CodeWindow\".",
              " The ", tags$code("[1]"), " just means this is the first value",
              " in the output.")
          ),
          p("Try typing the code out yourself rather than copying and pasting.",
            " Get into the habit of saving your code in a script file; you will",
            " submit scripts so TAs can check that you completed the exercises."),
          tags$hr(),
          
          h3("Output can also be a plot"),
          p("On a typical RStudio setup, the plot appears in the Plots pane."),
          tags$pre(class = "code-box", "plot(rnorm(1000))"),
          actionButton("new_numbers", "Resample"),
          imageOutput("rnorm_plot", height = "auto"),
          uiOutput("rnorm_text")
        )
      ),
      
      tags$hr(),
      helpText("Glenn Tattersall, PhD")
    )
  )
)


# ---------------------------------------------------------
# SERVER
# ---------------------------------------------------------
server <- function(input, output, session) {
  
  # ---- Quiz feedback (one observer per question) ----
  all_questions <- c(quiz_bank$welcome, quiz_bank$r,
                     quiz_bank$rstudio, quiz_bank$packages)
  
  for (q in all_questions) {
    local({
      qq <- q
      fb <- reactiveVal(NULL)
      
      observeEvent(input[[paste0(qq$id, "_check")]], {
        picked <- as.integer(input[[qq$id]])
        
        if (length(picked) == 0) {
          fb(div(class = "fb-wrong", "Please select an answer first."))
          return()
        }
        
        is_right <- setequal(picked, qq$correct)
        msgs     <- qq$msgs[picked]
        msgs     <- msgs[msgs != ""]
        
        if (is_right) {
          fb(div(class = "fb-correct",
                 strong("Correct! "),
                 if (length(msgs) > 0) HTML(paste(msgs, collapse = " "))))
        } else if (qq$type == "multiple") {
          intro <- if (!is.null(qq$wrong_intro)) qq$wrong_intro else "Not quite."
          fb(div(class = "fb-wrong",
                 strong(intro),
                 if (length(msgs) > 0)
                   tags$ul(lapply(msgs, function(m) tags$li(HTML(m))))))
        } else {
          fb(div(class = "fb-wrong",
                 strong("Not quite. "),
                 if (length(msgs) > 0) HTML(paste(msgs, collapse = " ")),
                 " Try again!"))
        }
      })
      
      output[[paste0(qq$id, "_fb")]] <- renderUI({ fb() })
    })
  }
  
  # ---- RStudio tour: pane descriptions ----
  output$pane_info <- renderUI({
    req(input$pane)
    switch(input$pane,
           console = tagList(
             h4("Console window"),
             p("This is where code is actually run. Type a line of code into the",
               " console and press Return, and R runs it immediately. The console is",
               " also where output and error messages appear."),
             screenshot_ui("ConsoleWindow.jpg", "The RStudio console pane")
           ),
           script = tagList(
             h4("Script window"),
             p("R is more useful if you save your code as you go. The script window",
               " is a text file of instructions that you can save, reopen, and share.",
               " You can run one line at a time, or all of it at once. R script",
               " files end in ", tags$code(".R"), ". If you want to share your work",
               " with someone, this is the file you would send them."),
             screenshot_ui("ScriptWindow.jpg", "The RStudio script pane")
           ),
           files = tagList(
             h4("Files / Plots window"),
             p("Here you can browse folders on your computer and see the plots you",
               " make. This pane is shared with other tabs along the top, such as",
               " Files, Plots, Packages, Help, and Viewer."),
             screenshot_ui("FilePlotWindow.jpg", "The RStudio files and plots pane")
           ),
           env = tagList(
             h4("Environment / History window"),
             p("Any time you save something in R (for example ",
               tags$code("x <- 5"), "), it is stored in the environment, and you",
               " can see it listed here. Think of the environment as R's workbench:",
               " anything not on the workbench is not available to R, so during",
               " your work you will load data and create variables that live here.",
               " The History tab keeps a record of the commands you have run."),
             screenshot_ui("EnvironmentHistoryWindow.jpg",
                           "The RStudio environment and history pane")
           )
    )
  })
  
  # ---- Code and output: live result ----
  output$code_out <- renderPrint({
    x <- "CodeWindow"
    x == "CodeWindow"
  })
  
  # ---- Random-number plot (auto-runs on load, rerolls on button) ----
  rnorm_data <- reactive({
    set.seed(1000 + input$new_numbers)
    rnorm(1000)
  })
  
  output$rnorm_plot <- render_base({
    y <- rnorm_data()
    par(mar = c(4.5, 4.5, 1, 1))
    plot(y, bty = "l", las = 1,
         xlab = "Index (order the numbers were drawn)",
         ylab = "rnorm(1000)")
  }, alt = "Scatterplot of 1000 random numbers from a normal distribution")
  
  output$rnorm_text <- renderUI({
    y <- rnorm_data()
    info_box(
      p(style = "margin-bottom:0;",
        "This plot shows 1000 random numbers drawn from a normal distribution",
        " (mean 0, standard deviation 1), in the order they were drawn. Most",
        " fall between \u{2212}2 and 2. Your plot will not match this one exactly,",
        " because the numbers are random. Press ", tags$b("Resample"),
        " to draw a new set. This time the largest value was ",
        sprintf("%.2f", max(y)), " and the smallest was ",
        sprintf("%.2f.", min(y)))
    )
  })
}

# Create the Shiny app object ---------------------------------
shinyApp(ui = ui, server = server)