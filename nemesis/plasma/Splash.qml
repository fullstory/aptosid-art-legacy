/*
    SPDX-FileCopyrightText: 2014 Marco Martin <mart@kde.org>
    SPDX-FileCopyrightText: 2026 Kel Modderman <kelvmod@gmail.com>

    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick
import org.kde.kirigami as Kirigami

Image {
    id: root

    property int stage
    readonly property string shape: width / height < 1.7 ? "16x10" : "16x9"
    readonly property int fade: Kirigami.Units.longDuration > 1 ? 1000 : 0

    source: "images/plain-" + shape + ".png"
    fillMode: Image.PreserveAspectCrop

    // the wallpaper itself, so Fred appears where the desktop has him
    Image {
        anchors.fill: parent
        source: "images/fred-" + root.shape + ".png"
        fillMode: Image.PreserveAspectCrop
        opacity: root.stage >= 2 ? 1 : 0
        Behavior on opacity {
            NumberAnimation { duration: root.fade }
        }
    }

    Image {
        anchors.centerIn: parent
        width: root.height * 64 / 1080
        height: width
        source: "images/spinner.png"
        opacity: root.stage < 5 ? 1 : 0
        Behavior on opacity {
            NumberAnimation { duration: root.fade }
        }
        RotationAnimator on rotation {
            from: 0
            to: 360
            duration: 2000
            loops: Animation.Infinite
            running: root.fade > 0
        }
    }
}
