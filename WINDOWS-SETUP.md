# VisionClaude on Windows + iPhone + Meta glasses

This branch (`windows-sideload`) builds the iPhone app in the cloud and runs the Claude side on a Windows PC.

## 1. Get the app file

GitHub → **Actions** → **Build iPhone app (unsigned)** → newest green run → download **VisionClaude-unsigned-ipa** and unzip it.
You get `VisionClaude-unsigned.ipa`.

## 2. Install it on the iPhone (Sideloadly)

1. Plug the iPhone into the PC with a cable. Unlock it and tap **Trust**.
2. Open **Sideloadly**. Drag `VisionClaude-unsigned.ipa` onto it.
3. Type **your Apple ID** in Sideloadly and click **Start**. Enter your password / 2-factor code when asked.
4. On the iPhone:
   - **Settings → General → VPN & Device Management** → tap your Apple ID → **Trust**.
   - **Settings → Privacy & Security → Developer Mode** → on → restart the phone → confirm **Turn On**.

With a free Apple ID the app stops opening after **7 days**. Repeat step 2 to refresh it (your settings stay).

## 3. Meta glasses

1. Wearables Developer Center: identity verification done, and a **test account** added.
2. Meta AI app (glasses connected): **Settings → App Info** → tap **App version** 5 times → turn on **Developer Mode** → **Enable**.

## 4. Start the Claude side on the PC

1. Double-click **Start VisionClaude.bat**. The first time, Claude Code asks you to sign in to your Claude account, to trust this folder, and to approve the **visionclaude** server: say yes to all three.
2. Open <http://localhost:18790> on the PC. It shows the **PC address** and the **Channel Token**.

The firewall only lets devices on the home network (10.1.10.x) reach port 18790.

## 5. Connect

In the VisionClaude app → **Settings**:

| Setting | Value |
|---|---|
| Host | PC address from the dashboard (e.g. 10.1.10.38) |
| Port | 18790 |
| Channel Token | from the dashboard |

Tap **Connect**. Then **Connect Glasses**: it opens the Meta AI app to approve the app and the camera.

## Safety notes

- Claude may **reply** to the phone without asking. Any other action (files, email, commands) still asks for approval in the PC window. Don't launch it with `--dangerously-skip-permissions`.
- The phone ↔ PC link is not encrypted (`ws://`). Use it on your home Wi-Fi only.
- Never share the Channel Token. To change it, delete `%USERPROFILE%\.claude\channels\visionclaude\.channel-token` and restart.
