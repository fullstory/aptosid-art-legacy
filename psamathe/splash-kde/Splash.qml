/*
    SPDX-FileCopyrightText: 2014 Marco Martin <mart@kde.org>

    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick
import org.kde.kirigami as Kirigami

Rectangle {
    id: root
    gradient: Gradient {
        GradientStop { position: 0.0; color: "@SKY0@" }
        GradientStop { position: 0.45; color: "@SKY1@" }
        GradientStop { position: 0.72; color: "@SKY2@" }
        GradientStop { position: @END@; color: "@SKY3@" }
    }

    property int stage
    readonly property real s: height / 1080

    onStageChanged: {
        if (stage == 2) {
            introAnimation.running = true;
        } else if (stage == 5) {
            introAnimation.target = spinner;
            introAnimation.from = 1;
            introAnimation.to = 0;
            introAnimation.running = true;
        }
    }

    Image {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        width: 3840 * root.s
        height: 440 * root.s
        source: "images/watermark.png"
    }

    Item {
        id: content
        anchors.fill: parent
        opacity: 0

        Image {
            id: spinner
            width: 64 * root.s
            height: width
            x: (parent.width - width) / 2
            y: 0.574 * parent.height - height / 2
            source: "images/spinner.png"
            RotationAnimator on rotation {
                from: 0
                to: 360
                duration: 2000
                loops: Animation.Infinite
                running: Kirigami.Units.longDuration > 1
            }
        }

        Image {
            width: 320 * root.s
            height: width
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: spinner.top
            source: "images/fred.png"
        }

        Image {
            width: 240 * root.s
            height: 84 * root.s
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 20 * root.s
            source: "images/aptosid.png"
        }
    }

    OpacityAnimator {
        id: introAnimation
        running: false
        target: content
        from: 0
        to: 1
        duration: 1000
        easing.type: Easing.InOutQuad
    }
}
