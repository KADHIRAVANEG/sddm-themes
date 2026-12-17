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
        Rectangle { x: 28; y: stage.height-250; width: stage.width-56; height: 126; color: "#e7f3f0eb"; radius: 4; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 48; y: stage.height-238; text: "Next stop: home"; color: "#28363f"; font.family: design.fontFamily; font.pixelSize: 24;  }
        Common.LoginForm { id: form; x: 48; y: stage.height-190; width: stage.width-96; controller: design.controller; accent: design.accent; foreground: "#28363f"; surface: "#e1ded9"; cornerRadius: 0; horizontal: true; underline: true; fontFamily: "sans-serif" }
        Text { x: 30; y: 48; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 74; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Text { x: 34; y: 139; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 22; objectName: "greeterTitle";  }
        Rectangle { x: 28; y: stage.height-250; width: stage.width-56; height: 4; color: "#a73b67"; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}
