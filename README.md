# Comment Loupe

Comments right on your website: press C, mark a spot, write what you think. Older comments still show what the page looked like back then. For websites that are still being worked on, and that not everyone should see yet. More at [commentloupe.com](https://commentloupe.com).

It runs in **your own Cloudflare account**. The website, the comments and the pictures stay there, and nobody else can see them.

## Install

[![Deploy to Cloudflare](https://deploy.workers.cloudflare.com/button)](https://deploy.workers.cloudflare.com/?url=https://github.com/jeffreylkarl/comment-loupe-install)

You need the finished website as a folder on your computer, a free Cloudflare account and a free GitHub account. Cloudflare's free plan is enough.

1. **Press the button.** Cloudflare connects to GitHub, because it keeps a small copy of this repository in your account and installs from there. If you can choose, give it access to selected repositories only.
2. **Fill in two fields:** your email address, and the name of your website. If you already have a GitHub repository called `comment-loupe`, change the project name. Leave everything else the way it is and press *Deploy*. It takes about two minutes.
3. **Open the new address.** It's closed for everyone, and says how to switch on the sign-in: at Cloudflare under *Workers & Pages*, your new service, *Security* (or *Access*), *Protect this Worker behind Access*, *All traffic*. There you also choose who may come in. [More about signing in](SIGN-IN.md)
4. **Sign in with your email address and drop in the folder of your website.** That's the folder your website's build produces, often called `dist`, `out`, `build` or `public`. The start page, `index.html`, is directly in it. Comment Loupe then checks from outside that nobody gets in without signing in.

Now give the address to the people who should comment.

## Afterwards

- **A new version of the website:** open the comment list, *Settings*, *Put a new version online*, and drop in the folder again. The comments stay.
- **A new version of Comment Loupe:** *Update available* appears next to the comment buttons, for you as the owner only. If Slack or email is connected, you also get a message about it there. Both lead to *Settings*. Connect updates there once, the page shows how. After that it's one click.
- **Messages about new comments** are optional: [by email](EMAIL.md) or [in Slack](SLACK.md).
- **Wrong email address or name typed in?** At Cloudflare open your service, *Settings*, *Variables and Secrets*, and change `OWNER` or `SITE_NAME`.
- **Remove it:** at Cloudflare delete the service, its database, its storage and the application under *Zero Trust*, *Access*. Then delete the repository in your GitHub account. All comments and the website in there are gone with it.

## Good to know

- Works with websites that consist of finished files. Websites that are put together on a server, such as WordPress, don't work yet.
- Pictures of older versions are taken by a browser at Cloudflare. Fonts your website brings along look the same there. Fonts that are only installed on your computer, such as Georgia, can be replaced by a similar one.
- Limits: 1 GB and 20,000 files for the website, 100 MB for one file.
- On Cloudflare's free plan nothing is billed. If one of its limits is used up, things stop working until it starts over.
- To find out about new versions, your installation reads a [public list](release.json) when you open the settings. It sends nothing about your website or the people on it.

This repository holds the finished program, compressed. [Software by others in it](program/LICENSES.txt)
