module ExampleTest exposing (suite)

import Example
import Expect
import Test exposing (..)


suite : Test
suite =
    describe "Example.greeting"
        [ test "greets by name" <|
            \_ ->
                Example.greeting "Elm" |> Expect.equal "Hello, Elm!"
        ]
