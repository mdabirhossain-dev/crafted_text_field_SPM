// Compile separately. This file checks SDK availability, not the package implementation.
import SwiftUI

@MainActor
private struct FieldProbe: View {
    let text: Binding<String>
    let selection: Binding<TextSelection?>
    let focus: FocusState<Bool>.Binding
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let feedbackID: Int

    var body: some View {
        #if os(tvOS) || os(watchOS)
        let field = TextField("Email", text: text)
        #else
        let field = TextField("Email", text: text, selection: selection)
        #endif
        let editor = field
            .textFieldStyle(.plain)
            .focused(focus)
            .animation(reduceMotion ? nil : .smooth(duration: 0.18), value: focus.wrappedValue)

        #if os(visionOS)
        if #available(visionOS 26, *) {
            editor.sensoryFeedback(.success, trigger: feedbackID)
        } else {
            editor
        }
        #else
        editor.sensoryFeedback(.success, trigger: feedbackID)
        #endif
    }
}
