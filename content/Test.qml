import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    width: 1920
    height: 1080

    ListView {
        id: listView
        width: 110
        height: 160
        highlightRangeMode: ListView.ApplyRange
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        snapMode: ListView.NoSnap
        flickableDirection: Flickable.VerticalFlick
        highlight: Rectangle {
            id: rectangle
            color: "#b0c4de"
            radius: 5
        }
        focus: true
        model: listmodel
        delegate: Item {
            x: 5
            width: 80
            height: 40
            Row {
                id: row1
                spacing: 10
                Rectangle {
                    width: 40
                    height: 40
                    color: colorCode
                }

                Text {
                    text: name
                    anchors.verticalCenter: parent.verticalCenter
                    font.bold: true
                }
            }

        }
        ListModel {
            id:listmodel
                    ListElement {
                        name: "Grey"
                        colorCode: "grey"
                    }

                    ListElement {
                        name: "Red"
                        colorCode: "red"
                    }

                    ListElement {
                        name: "Blue"
                        colorCode: "blue"
                    }

                    ListElement {
                        name: "Green"
                        colorCode: "green"
                    }
                }
    }

    Button {
        id: button
        x: 654
        y: 244
        text: qsTr("Button")
        property int count: 2

        onClicked: {
            listmodel.append({"name":"Red","colorCode" : "red"})
            count ++
            listView.currentIndex = count
            console.log(listView.currentIndex)
        }
    }
}

/*##^##
Designer {
    D{i:0;height:1080;width:1920}
}
##^##*/
