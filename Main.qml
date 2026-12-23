import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import vidDirector



ApplicationWindow {
    id: root
    width: 520
    height: 360
    visible: true
    title: "eggstract."
    color: Theme.background

    Backend { id: backend }

    ColumnLayout {
        anchors.centerIn: parent
        width: parent.width * 0.8
        spacing: Theme.spacing

        Label {
            Layout.alignment: Qt.AlignHCenter
            text: "Eggstract :3"
            color: Theme.accentLight
            font.pixelSize: 24
            font.bold: true
        }

        TextField {
            id: linkField
            Layout.fillWidth: true
            placeholderText: "Paste your youtube video link..."
            color: Theme.text
            selectionColor: Theme.accent
            onAccepted: backend.transfer(text)

            background: Rectangle {
                implicitHeight: 40
                radius: Theme.radius
                color: Theme.surface
                border.width: 1
                border.color: linkField.activeFocus ? Theme.accent : Theme.border
            }
        }

       RowLayout {
    Layout.fillWidth: true
    spacing: Theme.spacing

    CheckBox {
        id: useCookies
        checked: false
        text: "Use Cookies"

        indicator: Rectangle {
            implicitWidth: 20
            implicitHeight: 20
            x: useCookies.leftPadding
            y: (useCookies.height - height) / 2
            radius: Theme.radius
            color: Theme.surface
            border.width: 1
            border.color: useCookies.checked || useCookies.activeFocus ? Theme.accent
                        : useCookies.hovered ? Theme.accentHover
                        : Theme.border

            Rectangle {
                anchors.centerIn: parent
                width: 10
                height: 10
                radius: Theme.radius
                color: Theme.accent
                visible: useCookies.checked
            }
        }

        contentItem: Text {
            text: useCookies.text
            color: Theme.text
            verticalAlignment: Text.AlignVCenter
            leftPadding: useCookies.indicator.width + useCookies.spacing
        }
    }

    ComboBox {
        id: browserBox
        enabled: useCookies.checked
        opacity: enabled ? 1.0 : 0.5
        model: [ "Brave", "Chrome", "Chromium", "Edge", "Firefox", "Opera", "Safari", "Vivaldi", "Whale" ]

        background: Rectangle {
            implicitWidth: 140
            implicitHeight: 40
            radius: Theme.radius
            color: Theme.surface
            border.width: 1
            border.color: browserBox.activeFocus || browserBox.popup.visible ? Theme.accent
                        : browserBox.hovered ? Theme.accentHover
                        : Theme.border
        }

        contentItem: Text {
            leftPadding: 10
            rightPadding: browserBox.indicator.width + browserBox.spacing
            text: browserBox.displayText
            color: Theme.text
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        indicator: Canvas {
            x: browserBox.width - width - 10
            y: (browserBox.height - height) / 2
            width: 10
            height: 6
            contextType: "2d"
            onPaint: {
                context.reset()
                context.moveTo(0, 0)
                context.lineTo(width, 0)
                context.lineTo(width / 2, height)
                context.closePath()
                context.fillStyle = Theme.accentLight
                context.fill()
            }
        }

        delegate: ItemDelegate {
            width: browserBox.width
            height: 32
            highlighted: browserBox.highlightedIndex === index

            contentItem: Text {
                text: modelData
                color: parent.highlighted ? Theme.accentText : Theme.text
                verticalAlignment: Text.AlignVCenter
                elide: Text.ElideRight
            }
            background: Rectangle {
                color: parent.highlighted ? Theme.accent : "transparent"
            }
        }

        popup: Popup {
            y: browserBox.height + 2
            width: browserBox.width
            implicitHeight: Math.min(contentItem.implicitHeight + 2, 220)
            padding: 1

            contentItem: ListView {
                clip: true
                implicitHeight: contentHeight
                model: browserBox.popup.visible ? browserBox.delegateModel : null
                currentIndex: browserBox.highlightedIndex
                ScrollIndicator.vertical: ScrollIndicator { }
            }

            background: Rectangle {
                color: Theme.surface
                border.width: 1
                border.color: Theme.border
                radius: Theme.radius
            }
        }
    }
}
        

        Button {
            id: transferButton
            Layout.alignment: Qt.AlignHCenter
            enabled: !backend.busy
            text: backend.busy ? "Transfering ..." : "Get link >:P"
            onClicked: {
                console.log("clicked, input = ", linkField.text)
                backend.transfer(linkField.text, useCookies.checked, browserBox.currentText)
            }

            contentItem: Text {
                text: transferButton.text
                color: Theme.accentText
                font.bold: true
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            background: Rectangle {
                implicitHeight: 40
                radius: Theme.radius
                opacity: transferButton.enabled ? 1.0 : 0.5
                color: transferButton.down ? Theme.accentPressed
                     : transferButton.hovered ? Theme.accentHover
                     : Theme.accent
            }
        }

        

        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spacing

            Label {
                id: resultField
                Layout.fillWidth: true
                text: backend.resultUrl
                color: Theme.text
                elide: Text.ElideMiddle
            }
            Button {
                id: copyButton
                text: "Copy"
                enabled: backend.resultUrl !== ""
                onClicked: backend.copyToClipboard()

                contentItem: Text {
                    text: copyButton.text
                    color: Theme.accentText
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
                background: Rectangle {
                    implicitHeight: 28
                    radius: Theme.radius
                    opacity: copyButton.enabled ? 1.0 : 0.5
                    color: copyButton.down ? Theme.accentPressed
                         : copyButton.hovered ? Theme.accentHover
                         : Theme.accent
                }
            }
        }

        Label {
            id: statusLabel
            Layout.fillWidth: true
            visible: backend.errorMessage !== ""
            text: backend.errorMessage
            color: Theme.error
            wrapMode: Text.Wrap
        }
    }
}
