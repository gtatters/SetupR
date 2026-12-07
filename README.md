# Set Up R and RStudio

An interactive Shiny app that walks students through getting R working on their own computer. It runs entirely in the web browser (via [Shinylive](https://posit-dev.github.io/r-shinylive/)), so there is nothing to install to use it.

**Launch the app:** https://gtatters.github.io/SetupR/

## What it covers

The app is organised into six tabs:

1. **Welcome** – a quick checklist to see whether you need the tutorial at all
2. **Install R** – where to download R and how to install it
3. **Install RStudio** – what RStudio is, and how it differs from R
4. **Install Packages** – using `install.packages()` and `library()`, with the `tidyverse` as an example
5. **RStudio Tour** – the four main panes (Console, Script, Files/Plots, Environment/History)
6. **Code and Output** – how to read code and output in tutorials, with a live example plot

Tabs 1–4 include short self-check quizzes with instant feedback. You can retry any question as often as you like, and nothing is recorded.

## Running the app locally

If you already have R and the `shiny` package installed:

```r
shiny::runApp("path/to/SetupR")
```

Or open `app.R` in RStudio and click **Run App**.

## Repository contents

| File / folder | Purpose |
|---|---|
| `app.R` | The Shiny app (base R and `shiny` only, no other packages) |
| `www/` | RStudio screenshots used on the RStudio Tour tab |
| `docs/` | Shinylive export served by GitHub Pages |

## Rebuilding the web version

After editing `app.R`, regenerate the browser version with the working directory set to this folder:

```r
unlink("docs", recursive = TRUE)
shinylive::export(".", "docs")
```

To check it before pushing:

```r
httpuv::runStaticServer("docs", port = 8008)
```

Then commit and push. GitHub Pages serves the `docs/` folder from the `main` branch.

**Note for Safari:** keep quiz answer choices as plain text and write each question card out explicitly in the UI. An earlier version that built the cards with `lapply()` and put HTML inside the answer choices loaded in Chrome but crashed in Safari.

## Credits

Created by Glenn Tattersall, PhD, Department of Biological Sciences, Brock University.

Rebuilt as a standalone Shiny app from an earlier `learnr` tutorial. The tutorial videos are hosted on Vimeo (each opens in a new tab) and remain the property of their creators.
