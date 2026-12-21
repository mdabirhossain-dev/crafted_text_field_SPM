import SwiftUI
import CraftedTextField

struct FieldExample0: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.adaptive)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample1: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.tile)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample2: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.orbit)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample3: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.rail)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample4: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.split)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample5: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.ticket)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample6: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.brackets)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample7: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample8: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.filled)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample9: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.underline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample10: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.floating)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample11: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.notched)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample12: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.capsule)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample13: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.plain)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample14: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.square)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample15: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.soft)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample16: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.elevated)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample17: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.inset)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample18: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.doubleLine)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample19: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.dashed)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample20: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.dotted)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample21: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.gradient)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample22: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.material)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample23: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.monochrome)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample24: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.pillIcon)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample25: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.badge)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample26: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.banner)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample27: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.inline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample28: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.stacked)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample29: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.ledger)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample30: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.terminal)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample31: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.searchBar)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample32: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.cornerFold)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample33: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.ribbon)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample34: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.offset)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample35: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.frame)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample36: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.spotlight)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample37: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.slideUp)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample38: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.shrinkUp)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample39: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.centerUnderline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample40: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.splitUnderline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample41: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.trace)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample42: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.splitTrace)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample43: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.gradientTrace)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample44: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.cornerTrace)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample45: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.focusSweep)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample46: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.searchGlow)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample47: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.floatingEdge)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample48: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.name(text: $draft)
            .craftedStyle(.splitTrace)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedTitle(.shrinkUp)
            .craftedMetrics(.init(radius: 18.0, stroke: 1.25))
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample49: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.name(text: $draft)
            .craftedStyle(.trace)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedTitle(.floating)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample50: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.name(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedTitle(.floatingEdge)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample51: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedTitle(.slideUp)
            .craftedMetrics(.init(radius: 0.0, stroke: 2.0))
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample52: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.centerUnderline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedTitle(.slideUp)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample53: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 6)
            .craftedStyle(.splitTrace)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onChange)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCodeWave()
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample54: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample55: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.outline)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample56: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.underline)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample57: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.capsule)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample58: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.square)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample59: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.connected)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample60: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.minimal)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample61: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.tile)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample62: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.orbit)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample63: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.rail)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample64: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.split)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample65: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.ticket)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample66: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.brackets)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample67: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.frame)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample68: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.dashed)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample69: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.dotted)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample70: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.gradient)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample71: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.doubleLine)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample72: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.trace)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample73: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.splitTrace)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample74: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.gradientTrace)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample75: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.cornerTrace)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample76: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.grouped)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample77: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.badge)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample78: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.focusSweep)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample79: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.inset)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample80: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.native)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample81: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample82: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.outline)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample83: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.underline)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample84: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.capsule)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample85: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.square)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample86: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.connected)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample87: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.minimal)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample88: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.tile)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample89: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.orbit)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample90: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.rail)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample91: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.split)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample92: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.ticket)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample93: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.brackets)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample94: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.frame)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample95: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.dashed)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample96: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.dotted)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample97: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.gradient)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample98: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.doubleLine)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample99: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.trace)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample100: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.splitTrace)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample101: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.gradientTrace)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample102: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.cornerTrace)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample103: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.grouped)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample104: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.badge)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample105: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.focusSweep)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample106: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.inset)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample107: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft, length: 5)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedPINMask(size: .medium, symbol: .dot)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedCodeCellStyle(.native)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample108: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft).craftedPINMask(size: .small, symbol: .dot)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample109: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft).craftedPINMask(size: .small, symbol: .asterisk)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample110: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft).craftedPINMask(size: .medium, symbol: .dot)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample111: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft).craftedPINMask(size: .medium, symbol: .asterisk)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample112: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft).craftedPINMask(size: .large, symbol: .dot)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample113: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft).craftedPINMask(size: .large, symbol: .asterisk)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample114: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.automatic)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample115: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.plain)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample116: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.circle)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample117: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.filled)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample118: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample119: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.orbit)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample120: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.capsule)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample121: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.outline)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample122: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.text)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample123: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedClearStyle(.soft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample124: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.automatic, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample125: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.none, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample126: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.wave, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample127: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.reverseWave, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample128: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.centerOut, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample129: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.edgesIn, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample130: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.simultaneous, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample131: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.bounce, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample132: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.ripple, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample133: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.trace, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample134: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.cascade, duration: 0.3, stagger: 0.04)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample135: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboDropdown(.automatic).craftedFloatingDropdownLayer()
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample136: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboDropdown(.menu).craftedFloatingDropdownLayer()
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample137: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboDropdown(.floating).craftedFloatingDropdownLayer()
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample138: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboDropdown(.inline).craftedFloatingDropdownLayer()
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample139: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedRequired().craftedRequiredMarkerColor(.orange)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample140: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample141: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.tile)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample142: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.orbit)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample143: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.capsule)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample144: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.outline)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample145: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.shield)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample146: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.inline)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample147: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.split)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample148: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.concealed)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample149: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.meter)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample150: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedCompletionAnimation(.automatic, duration: 0.28, stagger: 0.045)
            .craftedSecureStyle(.checklist)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample151: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample152: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.minimal)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample153: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.tile)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample154: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.orbit)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample155: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.capsule)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample156: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.outline)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample157: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.inline)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample158: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.split)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample159: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.banner)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample160: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.expandable)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample161: View {
    @State private var draft = ""


    var body: some View {
        CraftedSearchBar(text: $draft, onSubmit: { _ in })
            .craftedStyle(.outline)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .craftedSearchStyle(.cancel)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample162: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .capsule).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample163: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .rounded).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample164: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .outlined).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample165: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .tinted).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample166: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .minimal).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample167: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .square).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample168: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .tile).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample169: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .rail).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample170: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .gradient).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample171: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .dashed).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample172: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .brackets).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample173: View {
    @State private var draft = ""
    @State private var tags = [String]()

    var body: some View {
        CraftedTokenInput("Tags", tokens: $tags, chipStyle: .badge).craftedStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample174: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboStyle(.automatic)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample175: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample176: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboStyle(.capsule)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample177: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboStyle(.outline)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample178: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboStyle(.rail)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample179: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboStyle(.minimal)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample180: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboStyle(.split)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample181: View {
    @State private var draft = ""


    var body: some View {
        CraftedComboBox("City", text: $draft, options: ["Dhaka"]).craftedComboStyle(.stacked)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample182: View {
    @State private var draft = ""

    @State private var document = NSAttributedString(string: "")
    var body: some View {
        CraftedRichTextEditor("Notes", text: $document).craftedRichTextStyle(.automatic)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample183: View {
    @State private var draft = ""

    @State private var document = NSAttributedString(string: "")
    var body: some View {
        CraftedRichTextEditor("Notes", text: $document).craftedRichTextStyle(.tile)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample184: View {
    @State private var draft = ""

    @State private var document = NSAttributedString(string: "")
    var body: some View {
        CraftedRichTextEditor("Notes", text: $document).craftedRichTextStyle(.capsule)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample185: View {
    @State private var draft = ""

    @State private var document = NSAttributedString(string: "")
    var body: some View {
        CraftedRichTextEditor("Notes", text: $document).craftedRichTextStyle(.outline)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample186: View {
    @State private var draft = ""

    @State private var document = NSAttributedString(string: "")
    var body: some View {
        CraftedRichTextEditor("Notes", text: $document).craftedRichTextStyle(.banner)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample187: View {
    @State private var draft = ""

    @State private var document = NSAttributedString(string: "")
    var body: some View {
        CraftedRichTextEditor("Notes", text: $document).craftedRichTextStyle(.split)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample188: View {
    @State private var draft = ""

    @State private var document = NSAttributedString(string: "")
    var body: some View {
        CraftedRichTextEditor("Notes", text: $document).craftedRichTextStyle(.stacked)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample189: View {
    @State private var draft = ""

    @State private var document = NSAttributedString(string: "")
    var body: some View {
        CraftedRichTextEditor("Notes", text: $document).craftedRichTextStyle(.minimal)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample190: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample191: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.name(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample192: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.password(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample193: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.newPassword(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample194: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.otp(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample195: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.pin(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample196: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.amount(text: $draft, currency: "BDT")
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample197: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.phone(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample198: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.url(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample199: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.search(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample200: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.multiline(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample201: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.username(text: $draft)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample202: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField("Reference", text: $draft, prompt: "AB-1234").craftedRules([.regex(#"[A-Z]{2}-[0-9]{4}"#)])
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample203: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedValidation(.onChange)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample204: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedValidation(.onBlur)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample205: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedValidation(.onSubmit)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample206: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedValidation(.manual)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample207: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedRules([.async(id: "local") { _ in try Task.checkCancellation(); return .valid }])
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample208: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.adaptive)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
            .environment(\.colorScheme, .light)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample209: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.adaptive)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
            .environment(\.colorScheme, .dark)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample210: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.adaptive)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "bn"))
            .environment(\.layoutDirection, .leftToRight)
            .environment(\.colorScheme, .light)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample211: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.adaptive)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "bn"))
            .environment(\.layoutDirection, .leftToRight)
            .environment(\.colorScheme, .dark)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample212: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.adaptive)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "ar"))
            .environment(\.layoutDirection, .rightToLeft)
            .environment(\.colorScheme, .light)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample213: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.adaptive)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("Use your preferred address."))
            .craftedMessage(nil)
            .environment(\.locale, Locale(identifier: "ar"))
            .environment(\.layoutDirection, .rightToLeft)
            .environment(\.colorScheme, .dark)
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample214: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedLeading { Image(systemName:"at") }
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample215: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedTrailing { Button("Help") {} }
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample216: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedTheme(CraftedTheme())
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample217: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedLeading { ProgressView() }
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample218: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedMetrics(.init(radius:22,stroke:2))
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample219: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft).craftedConfiguration(.init(style:.orbit,clear:.never))
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample220: View {
    @State private var draft = ""


    var body: some View {
        CraftedForm {
            CraftedTextField.email(text: $draft).craftedRequired()
            CraftedSubmitButton("Continue") {}
        }
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample221: View {
    @State private var draft = ""


    var body: some View {
        CraftedForm {
            CraftedTextField.password(text: $draft).craftedRequired()
            CraftedSubmitButton("Continue") {}
        }
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample222: View {
    @State private var draft = ""


    var body: some View {
        CraftedForm {
            CraftedTextField.amount(text: $draft, currency: "BDT").craftedRequired()
            CraftedSubmitButton("Continue") {}
        }
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample223: View {
    @State private var draft = ""


    var body: some View {
        CraftedForm {
            CraftedTextField.multiline(text: $draft).craftedRequired()
            CraftedSubmitButton("Continue") {}
        }
    }
}

import SwiftUI
import CraftedTextField

struct FieldExample224: View {
    @State private var draft = ""


    var body: some View {
        CraftedTextField.email(text: $draft)
            .craftedStyle(.adaptive)
            .craftedSize(.regular)
            .craftedMotion(.smooth)
            .craftedValidation(.onBlur)
            .craftedHaptics(.off)
            .craftedClear(.whileEditing)
            .craftedUndo(true)
            .craftedRequired(false)
            .craftedHelper(.verbatim("line\t1\rline 2"))
            .craftedMessage(.error("Please correct this entry."))
            .craftedLimit(.soft(42))
            .craftedLeading("\\(attack())\n\"x")
            .craftedTrailing("\\")
            .craftedTheme({ var theme = CraftedTheme()
            theme.light.accent = .teal
            theme.dark.accent = .teal
            return theme }())
            .environment(\.locale, Locale(identifier: "en"))
            .environment(\.layoutDirection, .leftToRight)
    }
}