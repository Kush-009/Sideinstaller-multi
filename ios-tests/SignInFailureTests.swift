import Foundation
import Testing
@testable import SideInstaller

@Suite("Sign-in errors")
struct SignInFailureTests {
    @Test("-20970 stops without blaming the password")
    @MainActor
    func refusedBeforePassword() {
        let error = "GrandSlam error during initial login request: Auth error -20970"
        #expect(Engine.isCredentialError(error))
        let message = Engine.credentialErrorMessage(for: error)
        #expect(message.contains("-20970"))
        #expect(message != Engine.credentialErrorMessage(for: "Auth error -22406"))
    }

    @Test("Actual password rejection retains its explanation")
    @MainActor
    func wrongPassword() {
        let error = "Auth error -22406"
        #expect(Engine.isCredentialError(error))
        #expect(!Engine.credentialErrorMessage(for: error).contains("-20970"))
    }

    @Test("Environment refusal is distinct from a password rejection")
    @MainActor
    func environmentRefusal() {
        let error = "Auth error -29004: possible environment mismatch"
        #expect(RefreshRouting.isEnvironmentRefusal(error))
        #expect(!Engine.isCredentialError(error))
        #expect(Engine.environmentRefusalMessage.contains("-29004"))
    }
}
