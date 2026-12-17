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
        Rectangle { x: stage.width-380; y: 160; width: 350; height: 300; color: "#f5fff1d4"; radius: 18; border.color: "#614028"; border.width: 3;  }
        Rectangle { x: stage.width-365; y: 145; width: 160; height: 35; color: design.accent; radius: 6; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-352; y: 149; text: "Trainer profile"; color: "#392916"; font.family: design.fontFamily; font.pixelSize: 18;  }
        Text { x: stage.width-352; y: 200; text: design.clockText; color: "#614028"; font.family: design.fontFamily; font.pixelSize: 42; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: stage.width-352; y: 265; width: 294; controller: design.controller; accent: design.accent; foreground: "#614028"; surface: "#eadfc8"; cornerRadius: 12; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Text { x: 28; y: 65; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 30; objectName: "greeterTitle";  }
    }
}
