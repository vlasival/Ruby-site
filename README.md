# Split Menu

Split Menu is a small Ruby on Rails MVP for splitting a restaurant or grocery
check between people.

The app lets you:

- create checks;
- add people;
- add menu or grocery items;
- quickly paste multiple items from text;
- mark who shared each item in a mobile-friendly matrix;
- calculate each person's total, including service or tips.

## How To Run

Open a terminal in the project folder:

```bash
cd /Users/ivanvlasenko/Documents/Ruby-site
```

Install Ruby gems:

```bash
bundle install
```

Create a local environment file if you need to override defaults:

```bash
cp .env.example .env
```

Run database migrations:

```bash
bin/rails db:migrate
```

Load example data:

```bash
bin/rails db:seed
```

Start the Rails server:

```bash
bin/rails server -p 3000
```

Then open:

```text
http://127.0.0.1:3000
```

To stop the server, press `Ctrl+C` in the terminal where it is running.

## Useful Commands

Run tests:

```bash
bin/rails test
```

Show all routes:

```bash
bin/rails routes
```

Open Rails console:

```bash
bin/rails console
```

Reset the development database and reload seed data:

```bash
bin/rails db:drop db:create db:migrate db:seed
```

## Environment Variables

Local secrets and machine-specific settings should live in `.env`, not in git.
Use `.env.example` as the safe template.

Common variables:

- `PORT` - local Rails server port, defaults to `3000`;
- `RAILS_MAX_THREADS` - Puma and database connection pool size;
- `RAILS_MASTER_KEY` - required for production credentials and deploys;
- `RAILS_LOG_LEVEL` - production log verbosity;
- `WEB_CONCURRENCY` - number of Puma worker processes in production;
- `SOLID_QUEUE_IN_PUMA` - runs Solid Queue inside Puma for simple deploys;
- `REDIS_URL` - reserved for Action Cable or future Redis-backed features;
- `KAMAL_REGISTRY_PASSWORD` - container registry token for Kamal deploys;
- `GITHUB_TOKEN` - optional token for private dependencies or image builds.

## What Was Built

This project was created as a Rails learning MVP.

The first product idea was a practical bill-splitting app: upload or enter a
restaurant menu/check, add people, assign each item to the people who ate it,
and calculate fair totals.

For the visual direction, we chose a bright, large, mobile app-like UI called
`Menu Matrix`: items are rows, people are columns, and each circle toggles
whether a person shared that item.

## Rails Structure

Rails organizes the app around MVC:

- `models` hold data rules, relationships, and calculations;
- `controllers` receive web requests and decide what happens next;
- `views` render HTML for the browser;
- `routes` map URLs to controller actions;
- `migrations` describe database schema changes.

Key files:

- `app/models/bill.rb` - check-level logic and total calculations;
- `app/models/person.rb` - people who participate in a check;
- `app/models/item.rb` - menu or grocery items;
- `app/models/share.rb` - the join model connecting people and items;
- `app/controllers/bills_controller.rb` - check pages and CRUD actions;
- `app/controllers/people_controller.rb` - add/remove people;
- `app/controllers/items_controller.rb` - add/remove items and bulk item input;
- `app/controllers/shares_controller.rb` - toggle who shared an item;
- `app/views/bills/show.html.erb` - the main bill-splitting matrix;
- `app/assets/stylesheets/application.css` - the mobile UI styling;
- `config/routes.rb` - all URL routes;
- `db/seeds.rb` - example `Sushi Night` data.

## Data Model

The app uses four main models:

```text
Bill
  has many People
  has many Items

Person
  belongs to Bill
  has many Shares
  has many Items through Shares

Item
  belongs to Bill
  has many Shares
  has many People through Shares

Share
  belongs to Item
  belongs to Person
```

`Share` is the important join table. Each row means:

```text
this person participated in this item
```

So when a circle is clicked in the matrix, Rails either creates or deletes a
`Share` record.

## How The Calculation Works

Each item has:

- `price`;
- `quantity`;
- shared people through `shares`.

An item's total price is:

```text
price * quantity
```

If four people share a `2400` item, each gets:

```text
2400 / 4 = 600
```

The service or tip amount is distributed proportionally. If a person consumed
more of the subtotal, they also receive a larger part of the service amount.

The main calculation lives in:

```text
app/models/bill.rb
```

Specifically:

- `subtotal`;
- `grand_total`;
- `totals`;
- `unassigned_items`.

## How The UI Works

The matrix screen is rendered by:

```text
app/views/bills/show.html.erb
```

Each circle is a normal Rails form:

```text
POST /bills/:id/toggle_share
```

That route goes to:

```text
SharesController#toggle
```

The controller finds the current bill, item, and person. If a `Share` already
exists, it deletes it. If it does not exist, it creates it. Then Rails redirects
back to the bill page and the totals update.

This keeps the first MVP simple: it works without custom JavaScript.

## Creation Notes

The project started from an empty folder and was generated with Rails:

```bash
rails new . --skip-git --database=sqlite3 --skip-action-mailbox --skip-action-text --skip-active-storage --skip-jbuilder
```

Then the project dependencies were installed with:

```bash
bundle install
```

Hotwire/importmap setup was completed with:

```bash
bin/rails importmap:install turbo:install stimulus:install
```

Models were generated for:

- `Bill`;
- `Person`;
- `Item`;
- `Share`.

Then migrations were edited manually to add:

- required fields;
- decimal precision for money values;
- defaults for service amount and quantity;
- unique indexes for people and shares.

Controllers and views were added next, followed by the mobile UI CSS and test
updates.

## Current Test Status

At the time this README was written:

```text
13 tests, 30 assertions, 0 failures, 0 errors, 0 skips
```

Run the suite any time with:

```bash
bin/rails test
```
