

defmodule PentoWeb.WrongLive do
  use PentoWeb, :live_view

  def mount(_params, _session, socket) do
    user=socket.assigns.current_scope.user
    random_number = Enum.random(1..10)
    {:ok, assign(
      socket,
      correct_number: random_number,
      score: 0,
      message: "Make a guess:",
      current_user: user)}
  end

  def render(assigns) do
    ~H"""
    <main class="px-4 py-20 sm:px-6 lg:px-8">
      <h1 class="mb-4 text-4xl font-extrabold">Your score: {@score}</h1>
      <h2>
        {@message}
      </h2>
      <h2>
      Hi {@current_user.username}!
      </h2>
      <br />
      <h2>
        <%= for n <- 1..10 do %>
          <.link href="#" class="px-2 py-1 mr-2 border border-black" phx-click="guess" phx-value-number={n}>
            <%= n %>
          </.link>
        <% end %>
      </h2>
      <h2>
        It's <%= time() %>
      </h2>
    </main>
    """
  end

  def handle_event("guess", %{"number" => guess}, socket) do
    user_guess = String.to_integer(guess)
    correct_number = socket.assigns.correct_number
    {message,score} = if user_guess == correct_number do
      {"Correct!", socket.assigns.score + 1 }
    else
        {"Wrong. Guess again", socket.assigns.score - 1 }
    end


    {
      :noreply,
      assign(
        socket,
        message: message,
        score: score
      )
    }
  end

  def time do
    DateTime.utc_now() |> to_string()
  end
end
