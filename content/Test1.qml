import QtQuick 6.2
import QtQuick.Controls 2.13
import QtQuick.Layouts 6.3

Rectangle {

    Column {
        anchors.fill: parent
        Rectangle {
            id: rectLog
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            height: 20
            Label {
                id: lableLog
                text: qsTr("程序输出")
                anchors.left: parent.left
                anchors.leftMargin: 5
                color: "white"
            }
            color: "#666666"
        }
        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: rectLog.bottom
            anchors.bottom: parent.bottom
            color: "black"
            border.color: "#caf7ff"

            ListView {
                id: listView
                anchors.fill: parent
                anchors.margins: 2
                flickableDirection: Flickable.VerticalFlick
                clip: true
                boundsBehavior: Flickable.StopAtBounds
                orientation: ListView.Vertical
                ScrollBar.vertical: ScrollBar {
                    id: scrollBar
                    visible: true
                    policy: ScrollBar.AsNeeded
                    onActiveChanged: {
                        console.log("onActiveChanged......")
                        active =  true

                    }
                    background: Rectangle {

                        color: "gray"
                    }
                }

                highlightRangeMode: ListView.NoHighlightRange
                highlight: Rectangle {
                    id: hl
                    color: "blue"
                    radius: 5
                }
                focus: true
                model: listmodel
                delegate:  Rectangle {
                    id: rectItem
                    width: parent.width
                    height: 20
                    color:  "#751def76"//(model.index % 2  == 0 ) ? "gray" : "white"
                    Text {

                        text: name
                        //wrapMode: Text.WordWrap
                        color: colorCode
                    }
                    anchors.margins: 2

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true

                        onClicked: {
                            listView.currentIndex = index
                            console.log("adhka="+listView.currentIndex)
                        }
                        //                        onEntered: {
                        //                            rectItem.color = "#a3a0a0"
                        //                        }
                        //                        onExited: {
                        //                            rectItem.color = "#2e2f30" //(model.index % 2  == 0 ) ? "gray" : "white"
                        //                        }
                    }
                }
            }
        }
        ListModel {
            id:listmodel

        }

    }

    Button {
        id: button
        x: 179
        y: 239
        text: qsTr("Button")
        property int count: 0

        onClicked: {
            listmodel.append({"name":"Red","colorCode" : "red"})
            count ++
            listView.currentIndex = count

            console.log(listView.currentIndex)
        }
    }

    RowLayout {
        id: rowLayout
        x: 0
        y: 0
        width: 300
        height: 300

        Rectangle {
            id: rectangle
            Layout.fillWidth:true
            Layout.fillHeight: true
            color: "#ffffff"
        }

        Rectangle {
            id: rectangle1
            Layout.fillWidth:true
            Layout.fillHeight: true
            color: "#ffffff"
        }

        Rectangle {
            id: rectangle2
            Layout.fillWidth:true
            Layout.fillHeight: true
            color: "#ffffff"
        }
    }

    Row {
        id: row
        width: 200
        height: 400
    }

}

/*##^##
Designer {
    D{i:0;height:300;width:300}D{i:16}D{i:17}
}
##^##*/
