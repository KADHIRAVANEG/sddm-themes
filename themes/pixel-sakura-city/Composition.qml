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
        Rectangle { x: 24; y: 235; width: 360; height: 225; color: "#f4f4e4e6"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 24; y: 205; width: 360; height: 30; color: "#dc85a2"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 40; y: 208; text: "Sakura station"; color: "#4f3040"; font.family: "monospace"; font.pixelSize: 20;  }
        Common.LoginForm { id: form; x: 44; y: 259; width: 320; controller: design.controller; accent: design.accent; foreground: "#4f3040"; surface: "#e8d6db"; cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { x: stage.width-225; y: 60; text: design.clockText; color: "#54394b"; font.family: design.fontFamily; font.pixelSize: 56; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Text { x: 28; y: 120; text: design.title; color: "#54394b"; font.family: design.fontFamily; font.pixelSize: 28; objectName: "greeterTitle";  }
        Rectangle { x: 384; y: 235; width: 12; height: 225; color: "#ba647f"; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}
