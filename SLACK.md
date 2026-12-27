# Messages in Slack

1. Open [api.slack.com/apps](https://api.slack.com/apps), *Create New App*, *From a manifest*, choose your workspace, and paste in the content of [slack-app.json](slack-app.json).
2. *Install to Workspace*. In some companies an administrator has to agree first.
3. Copy the *Bot User OAuth Token* under *OAuth & Permissions*. It works like a key, so don't give it to anyone.
4. At Cloudflare open your service, *Settings*, *Variables and Secrets*, *Add*, type *Secret*: the name `SLACK_TOKEN` and the token as its value.
5. In Comment Loupe open *Settings* and send yourself a test message.

Comment Loupe finds people by their email address, so the address they sign in with has to be the one they have in Slack. People in your workspace can then be @mentioned before they've opened the website. By default that's everyone with an address at the same domain as yours. To change it, store `PEOPLE_DOMAINS`, separated by commas.
