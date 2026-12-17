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
        Rectangle { x: 30; y: 140; width: 350; height: 310; color: "#ecece3ca"; radius: 12; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 43; y: 153; width: 324; height: 284; color: "transparent"; radius: 6; border.color: "#867553"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 60; y: 172; text: "Koi garden"; color: "#5e492b"; font.family: "serif"; font.pixelSize: 34;  }
        Text { x: 60; y: 220; text: design.clockText; color: "#5e492b"; font.family: design.fontFamily; font.pixelSize: 28; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: 60; y: 270; width: 290; controller: design.controller; accent: design.accent; foreground: "#5e492b"; surface: "#e2d8be"; cornerRadius: 6; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-215; y: 72; width: 130; height: 130; color: "transparent"; radius: 999; border.color: "#e8e2c4"; border.width: 2;  }
    }
}
