# Cookbook
Cookbook is a simple web application built with Ruby on Rails that helps users find recipes they can prepare with the ingredients they have at home. The application uses full-text search for efficient and accurate ingredient matching.

<img width="1153" height="861" alt="image" src="https://github.com/user-attachments/assets/fdcd80c5-14db-435e-aaeb-915eb7c8640a" />



## Objective
The main goal of this project is to deliver a prototype web application that allows users to input a list of ingredients and receive a list of relevant recipes.

## Tech Stack
- Ruby on Rails
- PostgreSQL
- [pg_search](https://github.com/Casecommons/pg_search) - full-text search capabilities.
- [pagy](https://github.com/ddnexus/pagy) - fast and efficient pagination.
- [rspec-rails](https://github.com/rspec/rspec-rails) - unit and controller tests.
- [bootstrap](https://getbootstrap.com/) - styling and responsive design.

Setup and Installation
Follow these steps to get the application running locally.

## Installation Steps
Install dependencies:

```bash
bundle install
```
Create and set up the database:
```bash
rails db:create
rails db:migrate
```

Seed the database with recipes:
Place the recipes.json file inside the db/ directory. Then, run the seed command:
```bash
rails db:seed
```
This command will parse the JSON file and populate the database.

Run the tests (optional but recommended):
```bash
bundle exec rspec
```
Start the server:
```bash
rails server
```
The application should now be running at 
```bash
http://localhost:3000.
```
Usage
Open your web browser and navigate to http://localhost:3000.

In the search bar, type one or more ingredients.

Click the "Search" button.

The application will display a gallery of recipes that contain all the ingredients you specified.

Click on any recipe card to view its detailed page, which includes the full ingredient list, preparation times, and other information.

<img width="923" height="790" alt="image" src="https://github.com/user-attachments/assets/1b5876cd-5cf0-47cb-bc19-dbab78d9ec29" />

