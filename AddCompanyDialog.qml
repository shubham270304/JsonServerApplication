import QtQuick
import QtQuick.Controls

Dialog {
    property bool darkTheme: false

    signal addClicked(string name, string logo, string products)

    width: 350
    height: 330

    anchors.centerIn: parent
    modal: true
    title: "Add Company"

    background: Rectangle {
        color: darkTheme ? "#303030" : "#f5f5f5"
        radius: 12
        border.width: 1
        border.color: darkTheme ? "#555555" : "#cccccc"
    }

    Column {
        anchors.fill: parent
        anchors.margins: 25
        spacing: 12

        TextField {
            id: nameField

            width: parent.width
            height: 40

            placeholderText: "Company Name"

            color: darkTheme ? "white" : "black"
            placeholderTextColor: darkTheme ? "lightgray" : "gray"

            background: Rectangle {
                color: darkTheme ? "#404040" : "white"
                border.color: darkTheme ? "#666666" : "#cccccc"
            }
        }

        TextField {
            id: logoField

            width: parent.width
            height: 40

            placeholderText: "Logo URL"

            color: darkTheme ? "white" : "black"
            placeholderTextColor: darkTheme ? "lightgray" : "gray"

            background: Rectangle {
                color: darkTheme ? "#404040" : "white"
                border.color: darkTheme ? "#666666" : "#cccccc"
            }
        }

        TextField {
            id: productsField

            width: parent.width
            height: 40

            placeholderText: "Products split in( , )"

            color: darkTheme ? "white" : "black"
            placeholderTextColor: darkTheme ? "lightgray" : "gray"

            background: Rectangle {
                color: darkTheme ? "#404040" : "white"
                border.color: darkTheme ? "#666666" : "#cccccc"
            }
        }

        Text {
            id: errorText

            width: parent.width

            text: "Please fill all the fields"
            color: "#d9534f"

            font.pixelSize: 14
            horizontalAlignment: Text.AlignHCenter

            visible: false
        }

        Button {
            width: 100
            height: 40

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