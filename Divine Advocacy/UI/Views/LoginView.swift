import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authManager: AuthManager
    @State private var email = ""
    @State private var password = ""
    @State private var isPasswordVisible = false
    @FocusState private var focusedField: Field?

    enum Field { case email, password }

    private let navyBlue = Color(red: 0.102, green: 0.153, blue: 0.267)
    private let goldAccent = Color(red: 0.788, green: 0.663, blue: 0.431)

    var body: some View {
        ZStack {
            navyBlue.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    headerSection
                    formSection
                    demoHint
                }
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }

    private var headerSection: some View {
        VStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 110, height: 110)

                Image(systemName: "scale.3d")
                    .font(.system(size: 52, weight: .medium))
                    .foregroundColor(goldAccent)
                    .symbolRenderingMode(.hierarchical)
            }
            .padding(.top, 64)

            VStack(spacing: 6) {
                Text("Divine Advocacy")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)

                Text("Sign in to continue")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.65))
            }
        }
        .padding(.bottom, 48)
    }

    private var formSection: some View {
        VStack(spacing: 16) {
            inputField(
                label: "Email",
                placeholder: "your@email.com",
                text: $email,
                systemImage: "envelope",
                field: .email,
                contentType: .emailAddress,
                keyboardType: .emailAddress,
                autocapitalization: .never
            )

            passwordField

            if let error = authManager.errorMessage {
                errorBanner(error)
            }

            signInButton
        }
        .padding(.horizontal, 28)
    }

    private func inputField(
        label: String,
        placeholder: String,
        text: Binding<String>,
        systemImage: String,
        field: Field,
        contentType: UITextContentType,
        keyboardType: UIKeyboardType = .default,
        autocapitalization: TextInputAutocapitalization = .sentences
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.white.opacity(0.75))

            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .foregroundColor(.white.opacity(0.45))
                    .frame(width: 18)

                TextField(placeholder, text: text)
                    .textContentType(contentType)
                    .keyboardType(keyboardType)
                    .textInputAutocapitalization(autocapitalization)
                    .foregroundColor(.white)
                    .tint(goldAccent)
                    .focused($focusedField, equals: field)
            }
            .padding(15)
            .background(Color.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(focusedField == field ? goldAccent : Color.clear, lineWidth: 1.5)
            )
        }
    }

    private var passwordField: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Password")
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.white.opacity(0.75))

            HStack(spacing: 12) {
                Image(systemName: "lock")
                    .foregroundColor(.white.opacity(0.45))
                    .frame(width: 18)

                Group {
                    if isPasswordVisible {
                        TextField("••••••••", text: $password)
                    } else {
                        SecureField("••••••••", text: $password)
                    }
                }
                .textContentType(.password)
                .foregroundColor(.white)
                .tint(goldAccent)
                .focused($focusedField, equals: .password)

                Button {
                    isPasswordVisible.toggle()
                } label: {
                    Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                        .foregroundColor(.white.opacity(0.45))
                }
            }
            .padding(15)
            .background(Color.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(focusedField == .password ? goldAccent : Color.clear, lineWidth: 1.5)
            )
        }
    }

    private func errorBanner(_ message: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: "exclamationmark.circle.fill")
                .foregroundColor(Color(red: 1, green: 0.42, blue: 0.42))
            Text(message)
                .font(.system(size: 14))
                .foregroundColor(Color(red: 1, green: 0.42, blue: 0.42))
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.red.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    private var signInButton: some View {
        Button {
            Task {
                await authManager.signIn(email: email, password: password)
            }
        } label: {
            HStack(spacing: 10) {
                if authManager.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: navyBlue))
                        .scaleEffect(0.85)
                }
                Text(authManager.isLoading ? "Signing in..." : "Sign In")
                    .font(.system(size: 17, weight: .semibold))
            }
            .foregroundColor(navyBlue)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 17)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .disabled(authManager.isLoading || email.isEmpty || password.isEmpty)
        .opacity(email.isEmpty || password.isEmpty ? 0.55 : 1.0)
        .padding(.top, 4)
    }

    private var demoHint: some View {
        VStack(spacing: 5) {
            Text("Demo account")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.white.opacity(0.4))
            Text("demo@divineadvocacy.org")
                .font(.system(size: 13, design: .monospaced))
                .foregroundColor(.white.opacity(0.35))
            Text("password: demo123")
                .font(.system(size: 13, design: .monospaced))
                .foregroundColor(.white.opacity(0.35))
        }
        .padding(.top, 40)
        .padding(.bottom, 52)
    }
}

#Preview {
    LoginView()
        .environmentObject(AuthManager.shared)
}
