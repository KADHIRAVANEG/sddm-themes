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
        Rectangle { x: stage.width-380; y: 115; width: 330; height: 330; color: "transparent"; radius: 999; border.color: "#d7c4ff"; border.width: 3;  }
        Rectangle { x: stage.width-360; y: 190; width: 290; height: 268; color: "#efeee5fa"; radius: 32; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-340; y: 146; text: "Hello, little wanderer."; color: "#493659"; font.family: "serif"; font.pixelSize: 24;  }
        Text { x: stage.width-335; y: 210; text: design.clockText; color: "#493659"; font.family: design.fontFamily; font.pixelSize: 36; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: stage.width-335; y: 270; width: 240; controller: design.controller; accent: design.accent; foreground: "#493659"; surface: "#e1d4ed"; cornerRadius: 18; horizontal: false; underline: false; fontFamily: "sans-serif" }
    }
}
