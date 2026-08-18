import QtQuick
import QtQuick.Controls

Dialog {
    property string companyName: ""
    property string companyProducts: ""
    property string companyLogo: ""
    property string companyId: ""
    property int companyIndex: -1
    property bool darkTheme: false

    signal removeClicked()

    width: 320
    height: 390

    anchors.centerIn: parent
    modal: true

    background: Rectangle {
        color: darkTheme ? "#252525" : "white"
        radius: 16
        border.width: 2
        border.color: darkTheme ? "#555555" : "#cccccc"
    }

    Button {
        id: closeButton

        width: 32
        height: 32

        anchors.left: parent.left
        anchors.top: parent.top
        anchors.margins: 10

        text: "×"
        font.pixelSize: 20

        background: Rectangle {
            color: darkTheme ? "#444444" : "#eeeeee"
        }

        onClicked: {
            close()
        }
    }

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 12

        Image {
            width: 80
            height: 80

            anchors.horizontalCenter: parent.horizontalCenter

            source: companyLogo
            fillMode: Image.PreserveAspectCrop
        }

        Text {
            text: companyName
            width: parent.width
            horizontalAlignment: Text.AlignHCenter

            color: darkTheme ? "white" : "#222222"

            font.pixelSize: 24
            font.bold: true
        }

        Rectangle {
            width: parent.width
            height: 130

            radius: 10
            color: darkTheme ? "#3a3a3a" : "#eeeeee"

            Text {
                anchors.fill: parent
                anchors.margins: 12

                text: "Key Products:\n" + companyProducts

                color: darkTheme ? "white" : "#222222"

                font.pixelSize: 16
                wrapMode: Text.WordWrap
            }
        }

        Button {
            width: 130
            height: 40

            anchors.horizontalCenter: parent.horizontalCenter

            text: "Remove Item"

            background: Rectangle {
                color: darkTheme ? "#3a3a3a" : "#eeeeee"
                radius: 5
            }

            contentItem: Text {
                text: "Remove Item"
                color: darkTheme ? "white" : "black"

                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter

                font.pixelSize: 14
            }

            onClicked: {
                removeClicked()
            }
        }
    }
}