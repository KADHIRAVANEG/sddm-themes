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
        Rectangle { x: stage.width-360; y: 125; width: 330; height: 330; color: "#f7fff0f2"; radius: 46; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-332; y: 146; text: "In full bloom"; color: "#773b55"; font.family: "serif"; font.pixelSize: 33;  }
        Text { x: stage.width-332; y: 197; text: design.clockText; color: "#773b55"; font.family: design.fontFamily; font.pixelSize: 38; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: stage.width-332; y: 260; width: 274; controller: design.controller; accent: design.accent; foreground: "#773b55"; surface: "#f1dbe2"; cornerRadius: 22; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-135; y: 90; width: 65; height: 65; color: "transparent"; radius: 999; border.color: "#ed8ba8"; border.width: 4;  }
    }
}
