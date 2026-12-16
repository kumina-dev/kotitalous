defmodule KotitalousWeb.PageController do
  use KotitalousWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
