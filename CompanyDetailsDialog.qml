import QtQuick
import QtQuick.Controls

Dialog {
    property string companyName: ""
    property string companyProducts: ""
    property string companyLogo: ""
    property string companyId: ""
    property int companyIndex: -1
    property var theme: ({})

    property bool editMode: false

    signal removeClicked()
    signal productsEdited(string companyId, string products)

    width: Constants.detailsDialogWidth
    height: Constants.detailsDialogHeight

    anchors.centerIn: parent
    modal: true

    onClosed: {
        editMode = false
    }

    background: Rectangle {
        color: theme.background
        radius: Constants.detailsDialogRadius
        border.width: 2
        border.color: theme.text
    }

    Button {
        id: closeButton

        width: Constants.closeButtonSize
        height: Constants.closeButtonSize

        anchors.left: parent.left
        anchors.top: parent.top
        anchors.margins: Constants.closeButtonMargin

        text: "×"
        font.pixelSize: Constants.closeButtonFontSize

        background: Rectangle {
            color: theme.card
        }

        contentItem: Text {
            text: "×"
            color: theme.text
            font.pixelSize: Constants.closeButtonFontSize

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter

            anchors.fill: parent
        }

        onClicked: {
            close()
        }
    }

    Column {
        anchors.fill: parent
        anchors.margins: Constants.detailsDialogMargin
        spacing: Constants.detailsDialogSpacing

        Image {
            width: Constants.detailsImageSize
            height: Constants.detailsImageSize

            anchors.horizontalCenter: parent.horizontalCenter

            source: companyLogo
            fillMode: Image.PreserveAspectCrop
        }

        Text {
            text: companyName
            width: parent.width
            horizontalAlignment: Text.AlignHCenter

            color: theme.text

            font.pixelSize: Constants.companyNameFontSize
            font.bold: true
        }

        Rectangle {
            width: parent.width
            height: Constants.productsHeight

            radius: Constants.productsRadius
            color: theme.card

            Text {
                visible: !editMode

                anchors.fill: parent
                anchors.margins: Constants.productsTextMargin

                text: "Key Products:\n" + companyProducts

                color: theme.text

                font.pixelSize: Constants.productsFontSize
                wrapMode: Text.WordWrap
            }

            TextArea {
                id: productsEditor

                visible: editMode

                anchors.fill: parent
                anchors.margins: Constants.productsTextMargin

                text: companyProducts
                placeholderText: "Enter products like:\n1. Product One\n2. Product Two\n3. Product Three"

                color: theme.text
                font.pixelSize: Constants.editProductsFontSize

                wrapMode: TextArea.Wrap
                selectByMouse: true

                background: Rectangle {
                    color: "transparent"
                }
            }
        }

        Button {
            visible: !editMode

            width: Constants.editButtonWidth
            height: Constants.editButtonHeight

            anchors.horizontalCenter: parent.horizontalCenter

            text: "Edit Products"

            background: Rectangle {
                color: theme.card
                radius: Constants.removeButtonRadius
            }

            contentItem: Text {
                text: "Edit Products"
                color: theme.text

                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter

                font.pixelSize: Constants.removeButtonFontSize
            }

            onClicked: {
                productsEditor.text = companyProducts
                editMode = true
            }
        }

        Row {
            visible: editMode

            anchors.horizontalCenter: parent.horizontalCenter
            spacing: Constants.footerSpacing

            Button {
                width: Constants.saveButtonWidth
                height: Constants.saveButtonHeight

                text: "Save"

                background: Rectangle {
                    color: theme.card
                    radius: Constants.removeButtonRadius
                }

                contentItem: Text {
                    text: "Save"
                    color: theme.text

                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter

                    font.pixelSize: Constants.removeButtonFontSize
                }

                onClicked: {
                    productsEdited(companyId, productsEditor.text)
                }
            }

            Button {
                width: Constants.cancelButtonWidth
                height: Constants.cancelButtonHeight

                text: "Cancel"

                background: Rectangle {
                    color: theme.card
                    radius: Constants.removeButtonRadius
                }

                contentItem: Text {
                    text: "Cancel"
                    color: theme.text

                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter

                    font.pixelSize: Constants.removeButtonFontSize
                }

                onClicked: {
                    editMode = false
                }
            }
        }

        Button {
            width: Constants.removeButtonWidth
            height: Constants.removeButtonHeight

            anchors.horizontalCenter: parent.horizontalCenter

            text: "Remove Item"

            background: Rectangle {
                color: theme.card
                radius: Constants.removeButtonRadius
            }

            contentItem: Text {
                text: "Remove Item"
                color: theme.text

                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter

                font.pixelSize: Constants.removeButtonFontSize
            }

            onClicked: {
                removeClicked()
            }
        }
    }
}