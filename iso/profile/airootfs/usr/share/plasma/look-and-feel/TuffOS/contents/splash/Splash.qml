import QtQuick

Rectangle {
    id: root
    color: "#000000"

    property int stage

    AnimatedImage {
        id: animation

        anchors.centerIn: parent

        width: Math.min(parent.width * 0.8, 650)
        height: Math.min(parent.height * 0.8, 650)

        source: "ado-ado-shield.gif"
        fillMode: Image.PreserveAspectFit
        asynchronous: true
        playing: true
        loops: Animation.Infinite
    }
}
