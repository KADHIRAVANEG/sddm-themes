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
        Rectangle { x: stage.width-390; y: 100; width: 365; height: 365; color: "#e4ddefd8"; radius: 182; border.color: "transparent"; border.width: 1;  }
        Text { x: stage.width-328; y: 146; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 25; objectName: "greeterTitle";  }
        Text { x: stage.width-328; y: 190; text: design.clockText; color: "#365d35"; font.family: design.fontFamily; font.pixelSize: 36; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: stage.width-334; y: 254; width: 252; controller: design.controller; accent: design.accent; foreground: "#365d35"; surface: "#cae2c0"; cornerRadius: 24; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-407; y: 83; width: 399; height: 399; color: "transparent"; radius: 999; border.color: "#aad3a0"; border.width: 2;  }
    }
}
