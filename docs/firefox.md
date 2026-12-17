# Firefox

## Fonts

Use `waree` for Thai sans-serif.

## Containers

```js
// const icons = ["fingerprint", "briefcase", "dollar", "cart", "vacation", "gift", "food", "fruit", "pet", "tree", "chill", "circle"]
// const colors = ["blue", "cyan", "green", "yellow", "orange", "red", "pink", "purple", "violet", "gray"]

const workspaceHosts = [
  "console.cloud.google.com",
  "docs.google.com",
  "drive.google.com",
  "gemini.google.com",
  "gmail.com",
  "jules.google.com",
  "meet.google.com",
  "notebooklm.google.com",
  "sheets.google.com",
];
if (workspaceHosts.includes(url.hostname)) {
  return { name: "Workspace", icon: "circle", color: "cyan" };
}

const anonHosts = [
  "maps.google.com",
  "www.google.com",
  // "www.youtube.com",
];
if (anonHosts.includes(url.hostname)) {
  return { name: "Anonymous", icon: "circle", color: "violet" };
}

if (url.hostname === "contacts.google.com")
  return { name: "Personlich", icon: "circle", color: "green" };
if (url.hostname === "chatgpt.com") return { name: "ChatGPT", icon: "circle", color: "gray" };
if (url.hostname === "old.reddit.com") return { name: "Reddit", icon: "circle", color: "red" };
if (url.hostname === "de.aipass.net") return { name: "AIPass", icon: "circle", color: "pink" };
if (url.hostname === "claude.ai") return { name: "Claude", icon: "circle", color: "orange" };

if (url.hostname === "github.com") return null;
```

## Privacy Settings

- Disable Telemetry Settings > Privacy & Security > Firefox Data Collection
- Change Search Engine Settings > Search (Switch to DuckDuckGo or Brave Search)
- Strict Protection Settings > Privacy & Security > Enhanced Tracking Protection (Set to Strict)
- DNS over HTTPS Settings > Privacy & Security > Enable Max Protection and set DNS to `https://dns.quad9.net/dns-query`

## Set Custom AI Chatbot

For Open WebUI.

Type `about:config` and set value for `browser.ml.chat.provider` as `https://chat.example.com/?model=gemma4-26b&temporary-chat=true`.

## Uset APT for Firefox

```bash
sudo snap remove firefox
cat /etc/apt/preferences.d/firefox-no-snap 2>/dev/null || echo "File doesn't exist yet"
```

```bash
# sudo vi /etc/apt/preferences.d/firefox-no-snap

# Prevent the firefox Snap from being installed via APT redirects
Package: firefox*
Pin: release o=Ubuntu*
Pin-Priority: -1
```

```bash
sudo apt remove firefox-snap-package-redirector 2>/dev/null || true

sudo apt update
sudo apt install -y curl gpg
```

```bash
# sudo vi /etc/apt/preferences.d/mozilla

# Prefer Mozilla's APT repository for Firefox and Thunderbird
Package: *
Pin: origin packages.mozilla.org
Pin-Priority: 1000
```

```bash
curl https://linux.firefox.com/ | sh
```

## uBlock Origin Blocklist

- [Microsoft GitHub Less Social](https://codeberg.org/toastal/github-less-social)
