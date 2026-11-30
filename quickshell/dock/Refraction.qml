import QtQuick
import "../services"

// Real refraction for a glass drop (the dock capsule). The dock reserves its
// strip of the screen, so what sits behind it is the wallpaper: this draws
// that wallpaper exactly where awww shows it, bent through refract.frag.
//
// `target` is the drop; `screen` the ShellScreen it's on.
Item {
    id: root

    required property Item target
    required property var screen
    property real radius: 24
    property real strength: 1
    // The drop's window sits at the bottom of the screen.
    property real windowY: 0
    property real windowX: 0

    anchors.fill: parent
    visible: strength > 0.01 && wall.status === Image.Ready

    readonly property size screenSize: Qt.size(screen ? screen.width : 1920, screen ? screen.height : 1080)

    // The wallpaper at screen size, cropped the way awww's cover fit does.
    Image {
        id: wall
        visible: false
        width: root.screenSize.width
        height: root.screenSize.height
        source: {
            const p = Wallpaper.pathFor(root.screen ? root.screen.name : "")
            return p ? "file://" + p : ""
        }
        sourceSize: Qt.size(width, height)
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        cache: false
    }

    ShaderEffect {
        anchors.fill: parent
        fragmentShader: Qt.resolvedUrl("refract.frag.qsb")
        property variant wall: wall
        property vector2d itemSize: Qt.vector2d(width, height)
        property vector2d itemPos: {
            // re-evaluated as the drop moves or resizes
            void root.target.x; void root.target.y; void root.target.width; void root.target.height
            const p = root.target.mapToItem(null, 0, 0)
            return Qt.vector2d(p.x + root.windowX, p.y + root.windowY)
        }
        property vector2d screenSize: Qt.vector2d(root.screenSize.width, root.screenSize.height)
        property real radius: root.radius
        property real rim: Math.min(18, Math.min(width, height) * 0.4)
        property real strength: root.strength
    }
}
