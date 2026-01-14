import QtQuick
import qs.Common
import qs.Services
import qs.Widgets
import qs.Modules.Plugins
import "packageService.js" as PackageService

PluginComponent {
    id: root

    property string displayText: "Loading..."
    property string countCommand: pluginData.countCommand || ""
    property string listCommand: pluginData.listCommand || ""
    property int refreshInterval: pluginData.refreshInterval || 60 // in minutes
    property array staleProcessList: []

    Component.onCompleted: {
        refreshCounts()
       
        // Set up periodic refresh
        Timer {
            interval: root.refreshInterval * 60 * 1000 // convert minutes to milliseconds
            repeat: true
            running: true
            onTriggered: {
                refreshCounts()
            }
        }
    }

    function refreshCounts() {
        if (countCommand == "" || listCommand == "") {
            root.displayText = "N/A"
            staleProcessList = []
            return;
        }

        PackageService.stalePackageCount(root, countCommand, function(count) {
            root.displayText = count.toString()
        })
        PackageService.stalePackagesList(root, listCommand, function(list) {
            root.staleProcessList = list
        })
    }

    horizontalBarPill: Component {
        Row {
            spacing: Theme.spacingS

            DankIcon {
                name: "widgets"
                size: Theme.iconSize
                color: Theme.primary
                anchors.verticalCenter: parent.verticalCenter
            }

            StyledText {
                text: root.displayText
                font.pixelSize: Theme.fontSizeMedium
                color: Theme.surfaceText
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    verticalBarPill: Component {
        Column {
            spacing: Theme.spacingXS

            DankIcon {
                name: "widgets"
                size: Theme.iconSize
                color: Theme.primary
                anchors.horizontalCenter: parent.horizontalCenter
            }

            StyledText {
                text: root.displayText
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceText
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}