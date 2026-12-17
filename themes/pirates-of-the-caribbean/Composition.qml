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
        Rectangle { x: 35; y: 105; width: 380; height: 350; color: "#eddfc69d"; radius: 2; border.color: "#5f4328"; border.width: 3;  }
        Text { objectName: "greeterTitle"; x: 62; y: 126; text: "The Black Pearl"; color: "#4c3422"; font.family: "serif"; font.pixelSize: 36;  }
        Rectangle { x: 62; y: 178; width: 326; height: 2; color: "#896a42"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: 62; y: 195; text: design.clockText; color: "#4c3422"; font.family: design.fontFamily; font.pixelSize: 34; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: 62; y: 258; width: 326; controller: design.controller; accent: design.accent; foreground: "#4c3422"; surface: "#ccb58e"; cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-220; y: 140; width: 150; height: 150; color: "transparent"; radius: 999; border.color: "#ceb386"; border.width: 3;  }
        Rectangle { x: stage.width-145; y: 120; width: 2; height: 190; color: "#ceb386"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: stage.width-240; y: 215; width: 190; height: 2; color: "#ceb386"; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}
