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

## Configure guest login

Create or select a Calls-enabled test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). For SwiftUI, you can enter an access token on the sign-in screen. For UIKit, choose **Sign in with ID** and enter your application ID, user ID, and access token, or scan a QR code that includes the token. Neither option requires a code change. If you use a token, skip the rest of this section.

**Guest login is off by default for new Sendbird applications.** Enable it only for a test application when signing in without a token. Never enable it in production for this sample.

| Setting | Default | For sign-in without a token |
| --- | --- | --- |
| Access token permission | Deny login | Read & Write |

Use a test user ID that has never been issued an access or session token. Users who have been issued a token still need one to sign in.

### Option 1. Use the Sendbird CLI

Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` below with your organization ID and the same test App ID you used in the sample. Check both IDs before running any command. If an AI assistant is helping, it should explain which settings it needs to change and ask for your approval first.

To preview the change, replace `--yes` with `--dry-run`.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 0 --yes
```

### Option 2. Use the Sendbird Dashboard

Select your test application in the [Sendbird Dashboard](https://dashboard.sendbird.com) and go to **Settings > Application > Security**. Under **Access token permission**, select **Read & Write** and click **Save**.

### After testing

Restore the previous access token permission. To return to the default, select **Deny login** and click **Save**, or run this command for the same test application.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 2 --yes
```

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
