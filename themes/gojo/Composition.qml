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
        Rectangle { x: stage.width-350; y: 0; width: 350; height: stage.height; color: "#f5ffffff"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-324; y: 70; text: "無限"; color: "#161616"; font.family: "serif"; font.pixelSize: 64;  }
        Text { x: stage.width-324; y: 160; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 22; objectName: "greeterTitle";  }
        Text { x: stage.width-324; y: 205; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 58; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: stage.width-324; y: 295; width: 298; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: "#f5ffffff"; cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-350; y: 0; width: 4; height: stage.height; color: "#101010"; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}
