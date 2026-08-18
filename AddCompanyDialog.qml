import QtQuick
import QtQuick.Controls

Dialog {
    property var theme: ({})

    signal addClicked(string name, string logo, string products)

    width: Constants.addDialogWidth
    height: Constants.addDialogHeight

    anchors.centerIn: parent
    modal: true
    title: "Add Company"

    background: Rectangle {
        color: theme.background
        radius: Constants.addDialogRadius
        border.width: 1
        border.color: theme.text
    }

    Column {
        anchors.fill: parent
        anchors.margins: Constants.addDialogMargin
        spacing: Constants.addDialogSpacing

        TextField {
            id: nameField

            width: parent.width
            height: Constants.inputHeight

            placeholderText: "Company Name"

            color: theme.text
            placeholderTextColor: theme.text

            background: Rectangle {
                color: theme.card
                border.color: theme.text
            }
        }

        TextField {
            id: logoField

            width: parent.width
            height: Constants.inputHeight

            placeholderText: "Logo URL"

            color: theme.text
            placeholderTextColor: theme.text

            background: Rectangle {
                color: theme.card
                border.color: theme.text
            }
        }

        TextField {
            id: productsField

            width: parent.width
            height: Constants.inputHeight

            placeholderText: "Products split in( , )"

            color: theme.text
            placeholderTextColor: theme.text

            background: Rectangle {
                color: theme.card
                border.color: theme.text
            }
        }

        Text {
            id: errorText

            width: parent.width

            text: "Please fill all the fields"
            color: "#d9534f"

            font.pixelSize: Constants.errorFontSize
            horizontalAlignment: Text.AlignHCenter

            visible: false
        }

        Button {
            width: Constants.addButtonWidth
            height: Constants.addButtonHeight

            anchors.horizontalCenter: parent.horizontalCenter

            text: "Add"

            onClicked: {

                if (nameField.text.trim() === "" ||
                    logoField.text.trim() === "" ||
                    productsField.text.trim() === "") {

                    errorText.visible = true
                    return
                }

                errorText.visible = false

                addClicked(
                    nameField.text,
                    logoField.text,
                    productsField.text
                )

                nameField.text = ""
                logoField.text = ""
                productsField.text = ""

                close()
            }
        }
    }
}