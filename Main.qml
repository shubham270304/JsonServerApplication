import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root
    visible: true
    width: 400
    height: 700
    title: "Company Cards"

    property bool darkTheme: false

    property string selectedCompanyName: ""
    property string selectedCompanyProducts: ""
    property string selectedCompanyLogo: ""
    property string selectedCompanyId: ""
    property int selectedCompanyIndex: -1

    background: Rectangle {
        color: darkTheme ? "#202020" : "white"
    }

    // Add Company
    function addCompany(name, logo, products) {
        var request = new XMLHttpRequest()

        request.open("POST", "http://localhost:3000/companies")

        request.setRequestHeader("Content-Type", "application/json")

        var productList = products.split(",")
        var formattedProducts = ""

        for (var index = 0; index < productList.length; index++) {
            formattedProducts += (index + 1) + ". " + productList[index].trim()

            if (index < productList.length - 1) {
                formattedProducts += "\n"
            }
        }

        var company = {
            name: name,
            logo: logo,
            products: formattedProducts
        }

        request.send(JSON.stringify(company))
    }

    AddCompanyDialog {
        id: addCompanyDialog

        darkTheme: root.darkTheme

        onAddClicked: function(name, logo, products) {
            addCompany(name, logo, products)
        }
    }

    // Delete Company
    function deleteCompany() {
        var request = new XMLHttpRequest()

        request.open(
            "DELETE",
            "http://localhost:3000/companies/" + selectedCompanyId
        )

        request.send()
    }

    // Get Companies
    function getCompanies() {
        var request = new XMLHttpRequest()

        request.open("GET", "http://localhost:3000/companies")

        request.onreadystatechange = function() {
            if (request.readyState === XMLHttpRequest.DONE) {

                var data = JSON.parse(request.responseText)

                companyModel.clear()

                for (var index = 0; index < data.length; index++) {
                    companyModel.append({
                        name: data[index].name,
                        logo: data[index].logo,
                        products: data[index].products,
                        id: data[index].id
                    })
                }
            }
        }

        request.send()
    }

    Component.onCompleted: {
        getCompanies()
    }

    // Company Details Dialog
    CompanyDetailsDialog {
        id: companyDialog

        companyName: selectedCompanyName
        companyProducts: selectedCompanyProducts
        companyLogo: selectedCompanyLogo
        companyId: selectedCompanyId
        companyIndex: selectedCompanyIndex
        darkTheme: root.darkTheme

        onRemoveClicked: {
            deleteCompany()
            companyModel.remove(selectedCompanyIndex)
            close()
        }
    }

    // List Model
    ListModel {
        id: companyModel
    }

    // Header
    header: Rectangle {
        height: 90
        color: darkTheme ? "#111111" : "#1976D2"

        Text {
            id: headerText
            anchors.centerIn: parent

            text: "Company from JSON Server"
            color: "white"
            font.bold: true
            font.pixelSize: 22
        }
    }

    // Main Content
    ListView {
        anchors.fill: parent
        anchors.margins: 10

        model: companyModel
        spacing: 10

        delegate: CompanyCard {
            width: ListView.view.width
            companyName: name
            companyLogo: logo
            darkTheme: root.darkTheme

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

    // Footer
    footer: Rectangle {
        height: 80
        color: darkTheme ? "black" : "white"

        Row {
            anchors.centerIn: parent
            spacing: 20

            Button {
                id: addButton
                width: 120
                height: 50
                text: "Add"

                onClicked: {

                    addCompanyDialog.open()
                }
            }

            Button {
                id: refreshButton
                width: 120
                height: 50
                text: "Refresh"

                onClicked: {
                    getCompanies()
                }
            }

            Button {
                id: themeButton
                width: 100
                height: 50
                text: "Theme"

                onClicked: {
                     root.darkTheme = !root.darkTheme
                }
            }
        }
    }
}