# iOS Quickstart for Direct Call of Sendbird Calls
![Platform](https://img.shields.io/badge/platform-iOS-orange.svg)
![Languages](https://img.shields.io/badge/language-Swift-orange.svg)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE.md)

## Introduction

This repository contains iOS sample apps that show how to build 1:1 voice and video calls with [Sendbird Calls SDK for iOS](https://github.com/sendbird/sendbird-calls-ios).

| Folder | Description |
|---|---|
| [`directcall-swiftui/`](directcall-swiftui) | **Main sample.** Sample app built with SwiftUI, CallKit and PushKit. Requires iOS 17.0 or later and Xcode 16 or later. |
| [`directcall-uikit/`](directcall-uikit) | Sample app built with UIKit and storyboards. Requires iOS 15.0 or later. |

Each folder is an independent Xcode project. Open the project in the folder you want to try and follow the README in that folder. If you are starting a new app, start with [`directcall-swiftui/`](directcall-swiftui).

Both apps use the same bundle identifier, `com.sendbird.calls.quickstart`, so that they can use the same VoIP push certificate. Install only one of them on a device at a time, and delete the installed one before you install the other. If you install the UIKit sample over the SwiftUI sample, iOS keeps the window scene of the SwiftUI sample, and the UIKit sample shows a black screen.

### More about Sendbird Calls for iOS

Find out more about Sendbird Calls for iOS on [Calls for iOS doc](https://sendbird.com/docs/calls/v1/ios/getting-started/about-calls-sdk). If you need any help in resolving any issues or have questions, visit [our community](https://community.sendbird.com).

## Configure your application

Create or select a Calls-enabled test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). You enter its App ID on the sign-in screen, so you don't need to change the code.

You don't need to change any security setting. Keep **Access token permission** on **Deny login**, which is the default for new applications. The sample signs in with an access token.

### 1. Create two test users

Create `sample-alice` and `sample-bob` with an access token each, in one of these ways. An access token works like a password: keep it out of your code, Git, and chats.

**Sendbird Dashboard** — Select your application in the [Sendbird Dashboard](https://dashboard.sendbird.com), go to **Users**, and click **Create user+**. Enter the user ID and a nickname, select **Issue access token**, and click **Create**. Copy the access token of each user.

**Claude Code or Codex** — With the [Sendbird Client Plugin](#build-with-claude-code-or-codex) and the Sendbird CLI plugin installed, ask:

```text
In test app `YOUR_APP_ID`, create `sample-alice` and `sample-bob`. For existing users, ask before issuing new tokens. Save each access token to a separate private file outside this repository and tell me the paths. Keep tokens out of chat and Git. Leave the code and app settings unchanged.
```

**Sendbird CLI** — Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` with the IDs from the lists, and run both commands. Each one saves the new user, including the access token, to a new private file.

```sh
sendbird chat user create --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --user-id sample-alice --nickname sample-alice --issue-access-token true --secret-output ~/sample-alice.json --yes
sendbird chat user create --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --user-id sample-bob --nickname sample-bob --issue-access-token true --secret-output ~/sample-bob.json --yes
```

The token is the `access_token` value in each file. Delete the files when you finish testing.

### 2. Sign in

Sign in as `sample-alice` with its token on one simulator or device, and as `sample-bob` with its token on another. Then call the other user ID.

- **SwiftUI**: Choose **Sign in manually** and enter the App ID, the user ID, and the access token.
- **UIKit**: Choose **Sign in with ID** and enter the same values.
- A QR code from Calls studio in the Dashboard also works if it includes the access token.

Both samples store the token on the device so that they can receive calls after a restart, and delete it when you sign out.

### In production

Your app gets the access token from your own server. The server checks who the user is and issues the token with the [Platform API](https://sendbird.com/docs/chat/platform-api/v3/user/creating-users/create-a-user). Never put a Platform API token in the app.

### If something doesn't work

- **Sign-in fails**: Check that the access token belongs to that user ID and that both are from the application whose App ID you use. A user ID without a token can't sign in while **Access token permission** is **Deny login**.
- **The CLI can't save the token**: `--secret-output` writes only to a new file. Use a path that doesn't exist yet.

## Build with Claude Code or Codex

The [Sendbird Client Plugin](https://tools.docs.sendbird.com/plugins/client) is Sendbird's official plugin for Claude Code and Codex. It adds Sendbird Chat, UIKit, and Calls (1-to-1 voice and video calls) to iOS, Android, React, and React Native apps, writing code from Sendbird documentation and the Sendbird SDK installed in your project. Its source is at [sendbird/sendbird-client-plugin](https://github.com/sendbird/sendbird-client-plugin).

The [Sendbird CLI plugin](https://tools.docs.sendbird.com/plugins/cli) signs you in to Sendbird and manages your apps, users, and channels, and the Client Plugin can take the App ID from the app you choose there. The CLI plugin needs Node.js 22.23.4 or a later 22.x release, or 24.22.1 or a later 24.x release, and its setup installs the Sendbird CLI with npm if it is missing.

In Claude Code:

```bash
claude plugin marketplace add sendbird/sendbird-plugins
claude plugin install sendbird-client@sendbird
claude plugin install sendbird-cli@sendbird
```

Open this sample's folder in a new session and run `/sendbird-cli:sendbird-setup` to sign in and choose your app. Then ask for a feature, for example "make incoming calls ring when the app is in the background".

In Codex:

```bash
codex plugin marketplace add sendbird/sendbird-plugins
codex plugin add sendbird-client@sendbird
codex plugin add sendbird-cli@sendbird
```

Start a new session. When Codex shows **Hooks need review**, choose **Review hooks**, check what each hook runs, and press `t` to trust them. Then call `$sendbird-cli:sendbird-setup` in this sample's folder to sign in and choose your app, and ask for a feature, for example "make incoming calls ring when the app is in the background".

The Client Plugin runs local shell scripts as hooks. Review [What runs on your machine](https://github.com/sendbird/sendbird-client-plugin#what-runs-on-your-machine) before installing.
