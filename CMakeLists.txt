cmake_minimum_required(VERSION 3.16)

project(JsonServerApplication VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appJsonServerApplication
    main.cpp
)

set_source_files_properties(Constants.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(appJsonServerApplication
    URI JsonServerApplication

    QML_FILES
        Main.qml
        CompanyCard.qml
        Constants.qml
        CompanyDetailsDialog.qml
        AddCompanyDialog.qml
        Api.js

    RESOURCES
        images/refresh-button.png
        images/color.png
        images/plus.png
        QML_FILES
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appJsonServerApplication PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appJsonServerApplication
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appJsonServerApplication
    PRIVATE Qt6::Quick
)

install(TARGETS appJsonServerApplication
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
