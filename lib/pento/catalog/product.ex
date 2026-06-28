defmodule Pento.Catalog.Product do
  use Ecto.Schema
  import Ecto.Changeset

  schema "products" do
    field :name, :string
    field :description, :string
    field :unit_price, :float
    field :sku, :integer
    field :user_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(product, attrs, user_scope) do
    product
    |> cast(attrs, [:name, :description, :unit_price, :sku])
    |> validate_required([:name, :description, :unit_price, :sku])
    |> validate_number(:unit_price, greater_than: 0.0)
    |> unique_constraint(:sku)
    |> put_change(:user_id, user_scope.user.id)
  end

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
    |> put_change(:user_id, user_scope.user.id)
  end





















end
