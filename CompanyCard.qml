import QtQuick
import QtQuick.Controls

Rectangle {
    property string companyName: ""
    property string companyLogo: ""
    property var theme: ({})

    signal cardClicked()

    height: Constants.cardHeight
    radius: Constants.cardRadius

    color: theme.card

    Image {
        width: Constants.cardImageSize
        height: Constants.cardImageSize

        anchors.left: parent.left
        anchors.leftMargin: Constants.cardImageLeftMargin
        anchors.verticalCenter: parent.verticalCenter

        source: companyLogo
        fillMode: Image.PreserveAspectCrop
    }

    Text {
        anchors.centerIn: parent

        text: companyName
        color: theme.text

        font.bold: true
        font.pixelSize: Constants.cardFontSize
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            cardClicked()
        }
    }
}