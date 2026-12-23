cmake_minimum_required(VERSION 3.21)
project(eggstract LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Widgets Quick QuickControls2)
qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(eggstract main.cpp)

set_source_files_properties(Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(eggstract
  URI vidDirector
    VERSION 1.0
    QML_FILES
        Main.qml
        Theme.qml
    SOURCES
        backend.hpp
        backend.cpp
)

target_link_libraries(eggstract PRIVATE Qt6::Quick Qt6::QuickControls2 Qt6::Widgets)

install(TARGETS eggstract RUNTIME DESTINATION bin)
