# Pento

To start your Phoenix server:

* Run `mix setup` to install and setup dependencies
* Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Learn more

* Official website: https://www.phoenixframework.org/
* Guides: https://hexdocs.pm/phoenix/overview.html
* Docs: https://hexdocs.pm/phoenix
* Forum: https://elixirforum.com/c/phoenix-forum
* Source: https://github.com/phoenixframework/phoenix

My Mac is coming soon!

(:user_id, user_scope.user.id)
  end

  def check_amount_discount(changeset, current_price) do
    discount_amount = get_field(changeset, :unit_price)
    if discount_amount < current_price do
      new_price = current_price - discount_amount
      changeset
    else
      add_error(changeset, :unit_price, "cannot be calculated")
    end
  end

  def markdown_product(product, )
  
  
  def check_markdown(changeset, current_price) do
    new_price = get_field(changeset, :unit_price)
    if new_price < current_price do
      changeset
    else
      add_error(changeset, :unit_price, "is not discounted")
    end
  end
  def markdown_changeset(product, attrs, user_scope)do
    product
    |> cast(attrs, [:unit_price])
    |> validate_required([:unit_price])
    |> check_markdown(product.unit_price)
    |> put_change