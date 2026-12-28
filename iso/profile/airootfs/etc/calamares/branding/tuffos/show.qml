import QtQuick 2.0
import calamares.slideshow 1.0

Presentation {
    id: presentation

    property int slideIndex: 0

    Timer {
        interval: 6000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: {
            presentation.slideIndex = (presentation.slideIndex + 1) % 3
            presentation.currentSlide = presentation.slideIndex
        }
    }

    Slide {
        Image {
            anchors.fill: parent
            source: "slides/abo.jpg"
            fillMode: Image.PreserveAspectCrop
            smooth: true
        }
    }

    Slide {
        Image {
            anchors.fill: parent
            source: "slides/plsgod.jpg"
            fillMode: Image.PreserveAspectCrop
            smooth: true
        }
    }

    Slide {
        Image {
            anchors.fill: parent
            source: "slides/yo.jpg"
            fillMode: Image.PreserveAspectCrop
            smooth: true
        }
    }

    function onActivate() {
        presentation.slideIndex = 0
        presentation.currentSlide = 0
    }

    function onLeave() {
        console.log("TuffOS slideshow deactivated")
    }
}
