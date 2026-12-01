//
//  AuthServiceTests.swift
//  QuickStartTests
//
//  Copyright © 2026 Sendbird Inc. All rights reserved.
//

import SendBirdCalls
import XCTest
@testable import QuickStart

/// Auto sign-in runs at launch, also when a VoIP push launched the app in the background before the network is ready.
///
/// The tests replace the Sendbird Calls sign-in with a fake one.
@MainActor
final class AuthServiceTests: XCTestCase {
    /// Lets the fake sign-in wait until the test opens it, so that another sign-in can start meanwhile.
    private final class Gate {
        private var isOpen = false
        private var waiters: [CheckedContinuation<Void, Never>] = []

        func wait() async {
            guard !isOpen else { return }
            await withCheckedContinuation { waiters.append($0) }
        }

        func open() {
            isOpen = true
            waiters.forEach { $0.resume() }
            waiters = []
        }
    }

    private let suiteName = "com.sendbird.calls.quickstart.tests.AuthServiceTests"
    private let credential = Credential(appId: "A", userId: "U", accessToken: nil)
    private var defaults: UserDefaults!
    private var store: CredentialStore!

    /// The errors that Sendbird Calls returns when it can't reach Sendbird server.
    private let networkErrorCodes: [SBCError.ErrorCode] = [
        .requestFailed,
        .websocketConnectionNotOpened,
        .websocketConnectionFailed,
        .noResponseDueToTimeout,
        .requestFailedDueToWebsocketConnectionLost,
    ]

    override func setUp() {
        super.setUp()
        defaults = UserDefaults(suiteName: suiteName)
        defaults.removePersistentDomain(forName: suiteName)
        store = CredentialStore(defaults: defaults)
        store.credential = credential
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        super.tearDown()
    }

    /// `SBCError` has no public initializer. It is an `NSError` whose code is the raw value of its `errorCode`,
    /// so the tests throw an `NSError` with the same code.
    private func sendbirdError(_ code: SBCError.ErrorCode) -> NSError {
        NSError(domain: "com.sendbird.calls.quickstart.tests", code: code.rawValue)
    }

    private func makeService(authenticateUser: @escaping (Credential) async throws -> Credential) -> AuthService {
        AuthService(store: store, authenticateUser: authenticateUser, hasSignedInUser: { false })
    }

    func test_autoSignIn_networkError_keepsCredential() async {
        for code in networkErrorCodes {
            store.credential = credential
            let service = makeService { _ in throw self.sendbirdError(code) }

            do {
                try await service.autoSignIn()
                XCTFail("Auto sign-in should fail with \(code)")
            } catch {}

            XCTAssertEqual(store.credential, credential, "\(code)")
            XCTAssertTrue(service.isSignedIn, "\(code)")
        }
    }

    func test_autoSignIn_rejectedCredential_clearsCredential() async {
        let service = makeService { _ in throw self.sendbirdError(.notAuthorized) }

        do {
            try await service.autoSignIn()
            XCTFail("Auto sign-in should fail")
        } catch {}

        XCTAssertNil(store.credential)
        XCTAssertFalse(service.isSignedIn)
    }

    func test_authenticateIfNeeded_duringAutoSignIn_signsInOnce() async throws {
        let gate = Gate()
        var signInCount = 0
        let service = makeService { credential in
            signInCount += 1
            await gate.wait()
            return credential
        }

        let autoSignIn = Task { try await service.autoSignIn() }
        while signInCount == 0 { await Task.yield() }
        // For example, the user answers on the CallKit screen before auto sign-in finishes.
        let authenticateIfNeeded = Task { try await service.authenticateIfNeeded() }
        for _ in 0..<10 { await Task.yield() }
        gate.open()
        try await autoSignIn.value
        try await authenticateIfNeeded.value

        XCTAssertEqual(signInCount, 1)
    }
}
