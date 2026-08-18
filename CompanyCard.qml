import QtQuick
import QtQuick.Controls

Rectangle {
    property string companyName: ""
    property string companyLogo: ""
    property bool darkTheme: false

    signal cardClicked()


    height: 120
    radius: 10

    color: darkTheme ? "#333333" : "lightcoral"

    Image {
        width: 70
        height: 70

        anchors.left: parent.left
        anchors.leftMargin: 20
        anchors.verticalCenter: parent.verticalCenter

        source: companyLogo
        fillMode: Image.PreserveAspectCrop
    }

    Text {
        anchors.centerIn: parent

        text: companyName
        color: darkTheme ? "white" : "black"

        font.bold: true
        font.pixelSize: 22
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            cardClicked()
        }
    }
}