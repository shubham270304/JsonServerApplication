pragma Singleton

import QtQuick

QtObject {

    // Window
    readonly property int windowWidth: 400
    readonly property int windowHeight: 700

    // Header
    readonly property int headerHeight: 90
    readonly property int headerFontSize: 22
    readonly property int smallHeaderFontSize: 18
    readonly property int smallWindowWidth: 500

    // Footer
    readonly property int footerHeight: 80
    readonly property int footerSpacing: 20

    // ListView
    readonly property int listViewMargin: 10
    readonly property int listViewSpacing: 10

    // Company Card
    readonly property int cardHeight: 120
    readonly property int cardRadius: 10
    readonly property int cardImageSize: 70
    readonly property int cardImageLeftMargin: 20
    readonly property int cardFontSize: 22

    // Add Company Dialog
    readonly property int addDialogWidth: 350
    readonly property int addDialogHeight: 330
    readonly property int addDialogMargin: 25
    readonly property int addDialogSpacing: 12
    readonly property int inputHeight: 40
    readonly property int addButtonWidth: 100
    readonly property int addButtonHeight: 40
    readonly property int addDialogRadius: 12
    readonly property int errorFontSize: 14

    // Company Details Dialog
    readonly property int detailsDialogWidth: 320
    readonly property int detailsDialogHeight: 450
    readonly property int detailsDialogMargin: 20
    readonly property int detailsDialogSpacing: 12
    readonly property int detailsDialogRadius: 16

    // Details Dialog Image
    readonly property int detailsImageSize: 80

    // Company Name
    readonly property int companyNameFontSize: 24

    // Products Section
    readonly property int productsHeight: 130
    readonly property int productsRadius: 10
    readonly property int productsTextMargin: 12
    readonly property int productsFontSize: 16

    // Close Button
    readonly property int closeButtonSize: 32
    readonly property int closeButtonMargin: 10
    readonly property int closeButtonRadius: 0
    readonly property int closeButtonFontSize: 20

    // Remove Button
    readonly property int removeButtonWidth: 130
    readonly property int removeButtonHeight: 40
    readonly property int removeButtonRadius: 5
    readonly property int removeButtonFontSize: 14

    // Footer Icon Buttons
    readonly property int footerButtonWidth: 80
    readonly property int footerButtonHeight: 60

    // Refresh Button
    readonly property int refreshButtonSize: 45
    readonly property int refreshButtonRightMargin: 20

    // Edit Products
    readonly property int editButtonWidth: 130
    readonly property int editButtonHeight: 40
    readonly property int saveButtonWidth: 80
    readonly property int saveButtonHeight: 40
    readonly property int cancelButtonWidth: 80
    readonly property int cancelButtonHeight: 40
    readonly property int editProductsFontSize: 16
}