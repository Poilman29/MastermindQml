cmake_minimum_required(VERSION 3.16)

project(MastermindQmlView VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appMastermindQmlView
    main.cpp
)

qt_add_qml_module(appMastermindQmlView
    URI MastermindQmlView
    VERSION 1.0
    QML_FILES

        QML_FILES Piece.qml PiecesBar.qml
        QML_FILES PiecesView.qml
        QML_FILES
        QML_FILES IndicatorsSquare.qml
        QML_FILES ChoicePiecesBar.qml DraggablePiece.qml PlayerChosenPiecesBar.qml
        QML_FILES ValidatorButton.qml
        SOURCES mainviewdelegate.h mainviewdelegate.cpp
        QML_FILES Main.qml
        QML_FILES IndicatorsView.qml
        RESOURCES
        SOURCES mainviewdelegate.cpp mainviewdelegate.h
        SOURCES piecesbardelegate.cpp piecesbardelegate.h
        QML_FILES IndicatorPiece.qml
        QML_FILES ResultPiecesBar.qml
        RESOURCES resources.qrc
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appMastermindQmlView PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appMastermindQmlView
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appMastermindQmlView
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appMastermindQmlView
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
