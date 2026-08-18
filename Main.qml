import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "Api.js" as Api

ApplicationWindow {
    id: root
    visible: true
    width: Constants.windowWidth
    height: Constants.windowHeight
    title: "Company Cards"

    property int themeIndex: 0

    property var themes: [
        {
            name: "light",
            background: "white",
            header: "#1976D2",
            card: "lightcoral",
            footer: "white",
            text: "black"
        },
        {
            name: "dark",
            background: "#202020",
            header: "#111111",
            card: "#333333",
            footer: "black",
            text: "white"
        },
        {
            name: "pink",
            background: "#FFF0F6",
            header: "#D63384",
            card: "#F8BBD0",
            footer: "#FCE4EC",
            text: "#4A1230"
        },
        {
            name: "purple",
            background: "#F3E5F5",
            header: "#7B1FA2",
            card: "#CE93D8",
            footer: "#EDE7F6",
            text: "#311B3F"
        }
    ]

    property string selectedCompanyName: ""
    property string selectedCompanyProducts: ""
    property string selectedCompanyLogo: ""
    property string selectedCompanyId: ""
    property int selectedCompanyIndex: -1

    background: Rectangle {
        color: root.themes[root.themeIndex].background
    }

    function addCompany(name, logo, products) {
        Api.addCompany(name, logo, products, function() {
            getCompanies()
        })
    }

    AddCompanyDialog {
        id: addCompanyDialog

        theme: root.themes[root.themeIndex]

        onAddClicked: function(name, logo, products) {
            addCompany(name, logo, products)
        }
    }

    function deleteCompany() {
        Api.deleteCompany(selectedCompanyId, function() {
            companyModel.remove(selectedCompanyIndex)
            companyDialog.close()
        })
    }

    function getCompanies() {
        Api.getCompanies(function(data) {

            companyModel.clear()

            for (var index = 0; index < data.length; index++) {
                companyModel.append({
                    name: data[index].name,
                    logo: data[index].logo,
                    products: data[index].products,
                    id: data[index].id
                })
            }
        })
    }

    CompanyDetailsDialog {
        id: companyDialog

        companyName: selectedCompanyName
        companyProducts: selectedCompanyProducts
        companyLogo: selectedCompanyLogo
        companyId: selectedCompanyId
        companyIndex: selectedCompanyIndex

        theme: root.themes[root.themeIndex]

        onRemoveClicked: {
            deleteCompany()
            companyModel.remove(selectedCompanyIndex)
            close()
        }
        onProductsEdited: function(companyId, products) {
            Api.updateCompanyProducts(companyId, products, function() {
                getCompanies()
                companyDialog.close()
            })
        }
    }

    ListModel {
        id: companyModel
    }

    header: Rectangle {
        height: Constants.headerHeight
        color: root.themes[root.themeIndex].header

        Text {
            id: headerText
            anchors.centerIn: parent

            text: "Company from JSON Server"
            color: root.themes[root.themeIndex].text
            font.bold: true
            font.pixelSize: parent.width < Constants.smallWindowWidth
                            ? Constants.smallHeaderFontSize
                            : Constants.headerFontSize
        }

        Button {
            id: refreshButton

            width: Constants.refreshButtonSize
            height: Constants.refreshButtonSize

            anchors.right: parent.right
            anchors.rightMargin: Constants.refreshButtonRightMargin
            anchors.verticalCenter: parent.verticalCenter

            onClicked: {
                getCompanies()
            }

            background: Rectangle {
                color: "transparent"
            }

            contentItem: Image {
                source: "qrc:/qt/qml/JsonServerApplication/images/refresh-button.png"
                fillMode: Image.PreserveAspectFit
            }
        }
    }

    ListView {
        anchors.fill: parent
        anchors.margins: Constants.listViewMargin

        model: companyModel
        spacing: Constants.listViewSpacing

        delegate: CompanyCard {
            width: ListView.view.width

            companyName: name
            companyLogo: logo

            theme: root.themes[root.themeIndex]

            onCardClicked: {
                selectedCompanyName = name
                selectedCompanyProducts = products
                selectedCompanyLogo = logo
                selectedCompanyIndex = index
                selectedCompanyId = id

                companyDialog.open()
            }
        }
    }

    footer: Rectangle {
        height: Constants.footerHeight
        color: root.themes[root.themeIndex].footer

        Row {
            anchors.centerIn: parent
            spacing: Constants.footerSpacing

            Button {
                id: addButton

                width: Constants.footerButtonWidth
                height: Constants.footerButtonHeight

                onClicked: {
                    addCompanyDialog.open()
                }

                background: Rectangle {
                    color: "transparent"
                }

                contentItem: Image {
                    source: "qrc:/qt/qml/JsonServerApplication/images/plus.png"
                    fillMode: Image.PreserveAspectFit
                }
            }

            Button {
                id: themeButton

                width: Constants.footerButtonWidth
                height: Constants.footerButtonHeight

                onClicked: {
                    root.themeIndex =
                            (root.themeIndex + 1) % root.themes.length
                }

                background: Rectangle {
                    color: "transparent"
                }

                contentItem: Image {
                    source: "qrc:/qt/qml/JsonServerApplication/images/color.png"
                    fillMode: Image.PreserveAspectFit
                }
            }
        }
    }
    Component.onCompleted: {
        getCompanies()
    }
}