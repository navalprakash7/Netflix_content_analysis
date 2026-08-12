# 🎬 Netflix Movies & TV Shows — Exploratory Data Analysis

## 🎯 Project Objective
This project explores the Netflix titles dataset to understand how Netflix's content library has evolved — across content type, release trends, geography, genre, and audience ratings. The workflow covers data cleaning, dtype optimization, and univariate/time-based visual analysis using pandas, matplotlib, and seaborn.

## 📋 Dataset Overview
The dataset contains catalog-level records of Movies and TV Shows available on Netflix, commonly used as a beginner-friendly benchmark dataset for EDA practice. It has **8,807 rows and 12 columns**.

**Columns:**

| Column         | Description                                                        |
|----------------|---------------------------------------------------------------------|
| show_id      | Unique ID for each title                                           |
| type         | Content type — Movie or TV Show                                    |
| title        | Title of the movie/show                                            |
| director     | Director(s) of the title (many missing values)                     |
| cast         | Main cast of the title                                             |
| country      | Country/countries of production                                    |
| date_added   | Date the title was added to Netflix                                 |
| release_year | Original release year of the title                                 |
| rating       | Audience/content rating (e.g. PG, TV-MA)                            |
| duration     | Duration — minutes for Movies, seasons for TV Shows                 |
| listed_in    | Genre(s)/categories the title is listed under                       |
| description  | Short summary of the title                                          |

## 🛠️ Tools Used
- Python
- pandas
- NumPy
- matplotlib
- seaborn
- Jupyter Notebook
- SQL (cleaned dataset exported for querying)

## 🧹 Data Cleaning
- Filled missing director, cast, country, and rating values with "Unknown" instead of dropping rows, to preserve dataset size.
- Dropped rows with missing date_added or duration (a small fraction of the data), leaving **8,794 rows**.
- Optimized dtypes: converted type, rating, and country to category for memory efficiency.
- Parsed date_added into proper datetime and extracted year_added and month_added columns for time-based analysis.

## 📊 Analysis

### 1. Movies vs TV Shows
Shows the proportion of Movies and TV Shows available on Netflix.

<img src="images/graph1.png" width="700">

### 2. Movies vs TV Shows Added Over the Years
Shows how Netflix's content library grew over time and which type was added more each year.

<img src="images/graph2.png" width="700">

### 3. Movies vs TV Shows Release Trend
Shows the release history of Netflix content and how content production changed over the years.

<img src="images/graph3.png" width="700">

### 4. Movies vs TV Shows Over the Months
Shows whether Netflix tends to add more content during certain months of the year.

<img src="images/graph4.png" width="700">

### 5. Top 10 Ratings
Shows the most common audience ratings assigned to Netflix content.

<img src="images/graph5.png" width="700">

### 6. Top 10 Countries
Shows which countries contribute the most content to Netflix.

<img src="images/graph6.png" width="700">

### 7. Release Year Distribution
Shows how content is distributed across release years and whether Netflix focuses on newer or older titles.

<img src="images/graph7.png" width="700">

### 8. Top 10 Genres
Shows the most common genres available in the Netflix catalog.

<img src="images/graph8.png" width="700">

### 9. Content Ratings by Type
Shows how audience ratings differ between Movies and TV Shows.

<img src="images/graph9.png" width="700">

### 10. Heatmap of Content Added by Month and Year
Shows the volume of content added for each month-year combination, helping identify seasonal and yearly trends.

<img src="images/graph10.png" width="700">

## ✅ Key Takeaways
- **Content Type**: Movies make up roughly 70% of the catalog versus 30% for TV Shows, showing Netflix's library has historically leaned toward films.
- **Growth Over Time**: Content additions grew explosively between 2016–2019 for both Movies and TV Shows, before leveling off from 2020 onward.
- **Release Recency**: Most titles were originally released after 2010, with a steep concentration between 2015–2020 — Netflix favors newer productions over classic titles.
- **Country**: The United States leads content contribution by a wide margin, followed by India and the United Kingdom, reflecting Netflix's strongest production and licensing markets.
- **Genre**: International Movies is the single most common genre, followed by Dramas and Comedies, highlighting Netflix's push into global, non-English content.
- **Rating**: TV-MA and TV-14 are the most frequent ratings, indicating the catalog skews toward mature/teen audiences rather than kids' content.
- **Seasonality**: Content additions aren't evenly spread across the year — certain months consistently see spikes in new releases, suggesting seasonal release scheduling.
- **Ratings by Type**: Movies consistently outnumber TV Shows across almost every rating category, reinforcing that Netflix's film catalog is broader across all audience segments.
