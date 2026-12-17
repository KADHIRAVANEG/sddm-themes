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
        Rectangle { x: stage.width-390; y: 115; width: 360; height: 340; color: "#f5f5c238"; radius: 0; border.color: "#703313"; border.width: 6;  }
        Rectangle { x: stage.width-370; y: 135; width: 320; height: 54; color: "#be321c"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-352; y: 144; text: "PLAYER SELECT"; color: "#fff5d1"; font.family: "monospace"; font.pixelSize: 27; font.bold: true; }
        Common.LoginForm { id: form; x: stage.width-354; y: 235; width: 288; controller: design.controller; accent: design.accent; foreground: "#432814"; surface: "#fff0c3"; cornerRadius: 0; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: 30; y: 60; text: "SUPER\nMARIO"; color: "#fff5ce"; font.family: "monospace"; font.pixelSize: 54; font.bold: true; }
        Text { x: 35; y: 205; text: design.clockText; color: "#fff5ce"; font.family: design.fontFamily; font.pixelSize: 40; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Rectangle { x: 36; y: 286; width: 70; height: 70; color: "#f2bd30"; radius: 0; border.color: "#844b21"; border.width: 4;  }
        Text { objectName: "greeterTitle"; x: 58; y: 291; text: "?"; color: "#fff0be"; font.family: "monospace"; font.pixelSize: 48;  }
    }
}
