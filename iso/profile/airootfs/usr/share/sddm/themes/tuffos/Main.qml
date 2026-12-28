import QtQuick 2.0
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#151311"

    property int sessionIndex: session.index

    TextConstants { id: textConstants }

    Background {
        anchors.fill: parent
        source: Qt.resolvedUrl(config.background)
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        width: 440
        height: 460
        anchors.centerIn: parent
        radius: 22
        color: "#dd1f1a17"
        border.color: "#76513a"
        border.width: 1

        Column {
            anchors.centerIn: parent
            width: 340
            spacing: 18

            Image {
                source: "images/tuffos-logo.png"
                width: 150
                height: 150
                anchors.horizontalCenter: parent.horizontalCenter
                fillMode: Image.PreserveAspectFit
            }

            Text {
                text: "TuffOS"
                color: "#e8ded5"
                font.pixelSize: 32
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }

            TextBox {
                id: user_entry
                width: parent.width
                height: 42
                text: userModel.lastUser
                font.pixelSize: 16
                color: "#302720"
                textColor: "#eee2d8"
                borderColor: "#76513a"
                focusColor: "#b58a68"
                hoverColor: "#9a6846"
                radius: 8
                KeyNavigation.tab: pw_entry
            }

            PasswordBox {
                id: pw_entry
                width: parent.width
                height: 42
                font.pixelSize: 16
                color: "#302720"
                textColor: "#eee2d8"
                borderColor: "#76513a"
                focusColor: "#b58a68"
                hoverColor: "#9a6846"
                radius: 8
                tooltipBG: "#302720"
                tooltipFG: "#eee2d8"
                KeyNavigation.backtab: user_entry
                Keys.onPressed: function(event) {
                    if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                        sddm.login(user_entry.text, pw_entry.text, sessionIndex)
                        event.accepted = true
                    }
                }
            }

            Rectangle {
                width: parent.width
                height: 44
                radius: 8
                color: loginMouse.containsMouse ? "#9a6846" : "#754b32"

                Text {
                    anchors.centerIn: parent
                    text: "Войти"
                    color: "#fff5eb"
                    font.pixelSize: 16
                    font.bold: true
                }

                MouseArea {
                    id: loginMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: sddm.login(user_entry.text, pw_entry.text, sessionIndex)
                }
            }
        }
    }

    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 28
        spacing: 28

        Text {
            id: clock
            color: "#e8ded5"
            font.pixelSize: 16

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clock.text =
                Qt.formatDateTime(new Date(), "dd.MM.yyyy  HH:mm:ss")
            }

            Component.onCompleted: text =
            Qt.formatDateTime(new Date(), "dd.MM.yyyy  HH:mm:ss")
        }

        Text {
            text: "Выключить"
            color: "#e8ded5"
            font.pixelSize: 16

            MouseArea {
                anchors.fill: parent
                onClicked: sddm.powerOff()
            }
        }

        Text {
            text: "Перезагрузить"
            color: "#e8ded5"
            font.pixelSize: 16

            MouseArea {
                anchors.fill: parent
                onClicked: sddm.reboot()
            }
        }
    }
}
