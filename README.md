# Calculator Rails

A simple calculator web app built with Ruby on Rails. It performs addition,
subtraction, multiplication, and division. All computation happens on the
server; dividing by zero shows a clear error message instead of crashing.

## Requirements

- Ruby 3.2.3
- Rails 7.1
- Bundler

## How to run

```sh
bundle install
rails server
```

Then open http://localhost:3000 in your browser.

## How it works

- `app/controllers/calculator_controller.rb` handles the form submit,
  parses the two numbers, applies the chosen operation, and returns either
  the result or a clear error (for example, division by zero).
- `app/views/calculator/index.html.erb` is the single-page form.
- Routes: `GET /` shows the calculator, `POST /calculate` computes.
