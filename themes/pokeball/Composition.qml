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
        Rectangle { x: stage.width-390; y: 85; width: 370; height: 380; color: "#f8f8f8"; radius: 40; border.color: "#282828"; border.width: 3;  }
        Rectangle { x: stage.width-387; y: 88; width: 364; height: 115; color: "#e63424"; radius: 36; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-355; y: 117; text: "Trainer login"; color: "white"; font.family: design.fontFamily; font.pixelSize: 32;  }
        Rectangle { x: stage.width-387; y: 200; width: 364; height: 8; color: "#282828"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: stage.width-230; y: 179; width: 50; height: 50; color: "white"; radius: 25; border.color: "#282828"; border.width: 5;  }
        Common.LoginForm { id: form; x: stage.width-355; y: 260; width: 300; controller: design.controller; accent: design.accent; foreground: "#202020"; surface: "#eeeeee"; cornerRadius: 20; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Text { x: 25; y: 25; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 36; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
    }
}
