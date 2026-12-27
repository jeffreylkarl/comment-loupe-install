# Messages by email

Comment Loupe sends emails through your own Google account. It may only send: it can't read, search or delete anything in that mailbox. Until this is set up, everything else works. (If people sign in with a password and a link by email, you've already done this.)

1. **Make a small Google app**, signed in to Google with the account the emails should come from.
   1. Create a project at [console.cloud.google.com/projectcreate](https://console.cloud.google.com/projectcreate), called "Comment Loupe".
   2. *APIs & Services*, *Library*, *Gmail API*: switch it on.
   3. *Google Auth Platform*, *Get started*: the name "Comment Loupe", your address, and as audience *Internal* in a company account, otherwise *Personal*.
   4. *Clients*, *Create client*, *Web application*. As authorized redirect URI enter the address of your installation followed by `/_loupe/mail/google`.
2. **Store two secrets** at Cloudflare: your service, *Settings*, *Variables and Secrets*, *Add*, type *Secret*.
   - `GOOGLE_CLIENT_ID`: the client ID Google shows
   - `GOOGLE_CLIENT_SECRET`: the client secret next to it
3. In Comment Loupe open the comment list, *Settings*, *Connect Gmail*, allow sending, and send yourself a test email.

Good to know:

- The emails show up in the *Sent* folder of that account, and answers to them arrive there.
- Google ends the connection when the account's password changes, when you take the access away, or after six months without an email. *Settings* then offers to connect again.
- Behind Cloudflare's login, people have to sign in before the links for muting work. To change that, add an application in Cloudflare Access for the exact path `/_loupe/mail/off` with a *Bypass* policy for everyone, and store `OPEN_MAIL_LINKS` with the value `yes`. These links are signed and can do nothing else.
