module Main exposing (main)

import Browser
import Element exposing (..)
import Example
import Html exposing (Html)


type alias Model =
    {}


type Msg
    = NoOp


init : Model
init =
    {}


update : Msg -> Model -> Model
update msg model =
    case msg of
        NoOp ->
            model


view : Model -> Html Msg
view _ =
    layout [] <|
        el [ centerX, centerY ] (text (Example.greeting "Elm"))


main : Program () Model Msg
main =
    Browser.sandbox
        { init = init
        , update = update
        , view = view
        }
