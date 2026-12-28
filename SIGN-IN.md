# Signing in

Comment Loupe never shows anything to someone who isn't signed in. You choose one of two ways.

| | Cloudflare's login | A password and a link by email |
|---|---|---|
| Who gets in | the people, addresses or domains you choose at Cloudflare | everyone who knows the password and confirms their email address |
| How many | 50 for free, after that the next person can't get in | no limit |
| Payment details | Cloudflare asks once, if you've never used Zero Trust | none |
| You also need | nothing | a Gmail account and a small Google app |

## Cloudflare's login

1. At Cloudflare open *Workers & Pages*, your service, *Security* (in some accounts the tab is called *Access*).
2. *Protect this Worker behind Access*, then *All traffic*.
3. Under *Add policy*, choose who may come in. You can add several.
   - *Cloudflare account*: the members of your Cloudflare account. If you're the only one, that's just you.
   - *Email domain*: everyone with an address at a domain, such as `example.com`. Enter only what comes after the @, and never a public one such as `gmail.com`: that would let in everyone who has an address there.
   - Single people: see [below](#single-people).
4. *Apply Access*.
5. Once per Cloudflare account: *Zero Trust*, *Integrations*, *Identity providers*, *Add an identity provider*, *One-time PIN*. Without it, only people with a Cloudflare account can sign in.

Your own address has to be among them. It's the one you gave during the installation (`OWNER`).

### Single people

1. At Cloudflare open *Zero Trust*, *Access controls*, *Policies*, *Add a policy*.
2. Name it after the website, for example "Fern & Fold guests". As *Selector* choose *Emails*, and as *Value* enter the addresses. Leave *Action* on *Allow*, and save.
3. Go back to your service, *Security*, and add this policy next to the one for yourself. Until then it does nothing.

Policies belong to your whole account and can be used for several websites. Whoever you add to one later gets into all of them, so make one for each website.

They sign in with a code they get by email, for which *One-time PIN* has to be switched on (step 5 above). To try it yourself, open the address in a private window.

## A password and a link by email

1. **Make a small Google app**, signed in to Google with the account that should send the links. This account is the owner, so it has to be the address in `OWNER`.
   1. Create a project at [console.cloud.google.com/projectcreate](https://console.cloud.google.com/projectcreate), called "Comment Loupe".
   2. *APIs & Services*, *Library*, *Gmail API*: switch it on.
   3. *Google Auth Platform*, *Get started*: the name "Comment Loupe", your address, and as audience *Personal* (in a company account *Internal*).
   4. *Clients*, *Create client*, *Web application*. As authorized redirect URI enter the address of your installation followed by `/_loupe/mail/google`.
2. **Store three secrets** at Cloudflare: your service, *Settings*, *Variables and Secrets*, *Add*, type *Secret*.
   - `GOOGLE_CLIENT_ID`: the client ID Google shows
   - `GOOGLE_CLIENT_SECRET`: the client secret next to it
   - `SITE_PASSWORD`: the password for your website, at least 10 characters
3. **Open your website and sign in first yourself.** Google asks once whether Comment Loupe may send emails for you. It can't read any.
4. Give the address and the password to the others.

As soon as there is a password, this way counts and not Cloudflare's login. If you had switched that on before, switch it off, or people have to sign in twice.

Optional: `LOGIN_PEOPLE` lets in only certain addresses and domains, separated by commas. `LOGIN_TITLE` is the heading of the sign-in page. People you've shut out are listed in the settings.
