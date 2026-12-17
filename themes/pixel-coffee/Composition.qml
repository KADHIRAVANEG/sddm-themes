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
        Rectangle { x: stage.width-350; y: 135; width: 320; height: 335; color: "#f4ead9bd"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-325; y: 153; text: "One more cup."; color: "#382b24"; font.family: "monospace"; font.pixelSize: 27;  }
        Text { x: stage.width-325; y: 198; text: design.clockText; color: "#382b24"; font.family: design.fontFamily; font.pixelSize: 32; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Rectangle { x: stage.width-325; y: 242; width: 270; height: 2; color: "#897154"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Common.LoginForm { id: form; x: stage.width-325; y: 270; width: 270; controller: design.controller; accent: design.accent; foreground: "#382b24"; surface: "#ded0b7"; cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: 30; y: 60; text: "Coffee\nand quiet."; color: "#fff1d7"; font.family: "serif"; font.pixelSize: 46;  }
    }
}
