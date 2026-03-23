

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick 2.15
import QtQuick.Controls 2.15

Rectangle {
    id: root
    width: 1280
    height: 720
    color: "black"

    property real arcRadius: 150

    MultiPointTouchArea {
        anchors.fill: parent
        minimumTouchPoints: 1
        maximumTouchPoints: 5
        touchPoints: [
            TouchPoint {
                id: touch1
            },
            TouchPoint {
                id: touch2
            },
            TouchPoint {
                id: touch3
            },
            TouchPoint {
                id: touch4
            },
            TouchPoint {
                id: touch5
            }
        ]
    }

    Item {
        visible: touch1.pressed
        Rectangle {
            x: touch1.x - width / 2
            y: touch1.y - height / 2
            width: arcRadius
            height: width
            color: "tran sparent"
            border.width: 1
            border.color: "red"
            radius: width / 2
        }

        Rectangle {
            y: touch1.y
            width: root.width
            height: 1
            color: "red"
        }

        Rectangle {
            x: touch1.x
            width: 1
            height: root.height
            color: "red"
        }
    }

    Item {
        visible: touch2.pressed
        Rectangle {
            x: touch2.x - width / 2
            y: touch2.y - height / 2
            width: arcRadius
            height: width
            color: "transparent"
            border.width: 1
            border.color: "green"
            radius: width / 2
        }

        Rectangle {
            y: touch2.y
            width: root.width
            height: 1
            color: "green"
        }

        Rectangle {
            x: touch2.x
            width: 1
            height: root.height
            color: "green"
        }
    }

    Item {
        visible: touch3.pressed
        Rectangle {
            x: touch3.x - width / 2
            y: touch3.y - height / 2
            width: arcRadius
            height: width
            color: "transparent"
            border.width: 1
            border.color: "blue"
            radius: width / 2
        }

        Rectangle {
            y: touch3.y
            width: root.width
            height: 1
            color: "blue"
        }

        Rectangle {
            x: touch3.x
            width: 1
            height: root.height
            color: "blue"
        }
    }

    Item {
        visible: touch4.pressed
        Rectangle {
            x: touch4.x - width / 2
            y: touch4.y - height / 2
            width: arcRadius
            height: width
            color: "transparent"
            border.width: 1
            border.color: "yellow"
            radius: width / 2
        }

        Rectangle {
            y: touch4.y
            width: root.width
            height: 1
            color: "yellow"
        }

        Rectangle {
            x: touch4.x
            width: 1
            height: root.height
            color: "yellow"
        }
    }

    Item {
        visible: touch5.pressed
        Rectangle {
            x: touch5.x - width / 2
            y: touch5.y - height / 2
            width: arcRadius
            height: width
            color: "transparent"
            border.width: 1
            border.color: "white"
            radius: width / 2
        }

        Rectangle {
            y: touch5.y
            width: root.width
            height: 1
            color: "white"
        }

        Rectangle {
            x: touch5.x
            width: 1
            height: root.height
            color: "white"
        }
    }

    // 返回主页
    Image {
        anchors.left: parent.left
        anchors.leftMargin: 30
        anchors.top: parent.top
        anchors.topMargin: 30

        source: "qrc:/img/home.png"
        sourceSize: Qt.size(64, 64)

        MouseArea {
            anchors.fill: parent
            onClicked: {
                rootStackView.f_pop()
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.75}
}
##^##*/
