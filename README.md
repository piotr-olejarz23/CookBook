# Cookbook
Cookbook is a simple web application built with Ruby on Rails that helps users find recipes they can prepare with the ingredients they have at home. The application uses full-text search for efficient and accurate ingredient matching.

<img width="1213" height="875" alt="image" src="https://github.com/user-attachments/assets/08823256-0fc0-4231-a086-a5924480e501" />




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

<img width="733" height="886" alt="image" src="https://github.com/user-attachments/assets/f81e6673-e609-4c0a-8ee1-5f1bff3bbca8" />


## User stories
- User Story 1: Finding Recipes by Ingredients =>
As a home cook with a few ingredients on hand,
I want to enter those ingredients into a search bar,
so that I can quickly find recipes I can make right now.

- User Story 2: Evaluating Search Results =>
As a user deciding on a meal,
I want to see a simple visual gallery of the results, showing just a picture and title,
so that I can easily scan my options and pick one that looks good.

- User Story 3: Viewing Recipe Details =>
As a user who has chosen a recipe,
I want to click on it to see a detailed view with the full ingredient list and cooking times,
so that I can get all the information needed to prepare the dish.
