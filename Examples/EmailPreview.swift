import CraftedTextField
import SwiftUI

struct EmailPreview: View {
    @State private var email = ""
    var body: some View {
        CraftedTextField.email(text: $email).padding(16)
    }
}
struct EmailPreviewProvider: PreviewProvider {
    static var previews: some View { EmailPreview().frame(width: 390) }
}
