from django.forms.widgets import Input, Select


class ChoicesJsBaseInput(Input):
    attrs = {"class": "choices-select"}

    class Media:
        css = {
            "all": [
                "https://cdn.jsdelivr.net/npm/choices.js/public/assets/styles/choices.min.css",
            ],
        }
        js = [
            "https://cdn.jsdelivr.net/npm/choices.js/public/assets/scripts/choices.min.js",
            "utils.js",
        ]


class ChoicesJsSelectInput(Select):
    input_type = "select"
    template_name = "forms/widgets/choicejs_select_input.html"


class ChoicesJsTextInput(ChoicesJsBaseInput):
    input_type = "text"
    template_name = "forms/widgets/choicejs_text_input.html"
