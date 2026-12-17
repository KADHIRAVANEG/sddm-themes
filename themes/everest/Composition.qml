// Theme-owned composition. Shared components provide behavior only.
import QtQuick 2.15
import "components" as Common

Common.CompactGreeter {
    id: design
    passwordField: form.passwordField
    Item {
        id: stage
        width: design.width / design.unit
        height: design.height / design.unit
        scale: design.unit
        transformOrigin: Item.TopLeft
        Rectangle { x: 0; y: 0; width: 355; height: stage.height; color: "#edebf4f5"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 28; y: 65; text: "Everest"; color: "#234451"; font.family: "serif"; font.pixelSize: 62;  }
        Text { objectName: "greeterTitle"; x: 30; y: 143; text: "Above the clouds"; color: "#234451"; font.family: design.fontFamily; font.pixelSize: 23;  }
        Text { x: 30; y: 210; text: design.clockText; color: "#234451"; font.family: design.fontFamily; font.pixelSize: 52; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: 30; y: 295; width: 295; controller: design.controller; accent: design.accent; foreground: "#234451"; surface: "#d7e5e9"; cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: 355; y: 0; width: 3; height: stage.height; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}
