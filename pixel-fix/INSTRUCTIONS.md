# Add Meta Pixel 2994109460972476 to the live Vercel site

Target file: **`client/index.html`** in the repo **`easypessy/easywurld.com`**
(on `main`). Vercel auto-deploys that branch, so committing to `main` is the whole job.

The finished file is next to this one: `easywurld-com-client-index.html`.
It is only 19 lines different from the current `main`. You can either
copy the whole file, or paste just the snippet below.

---

## Option 1 — Copy the whole file (easiest)

1. Open https://github.com/easypessy/easywurld.com/blob/main/client/index.html
2. Click the **copy** icon (top-right of the file box) — the two overlapping
   squares next to the **Raw** / **Blame** buttons. There is no pencil because
   you are probably not signed in, or you are not the repo owner / lack write
   access.
3. In this workspace, open `pixel-fix/easywurld-com-client-index.html`, select
   all, copy.
4. **Faster path with no GitHub editor at all:** use GitHub's upload flow —
   https://github.com/easypessy/easywurld.com/upload/main/client
   drag in the finished `index.html` (rename it to `index.html` first), and
   commit. Upload replaces the file in place.

## Option 2 — Paste the snippet only

In `client/index.html`, find the **last** `</script>` before `</head>`
(that is the end of the `application/ld+json` LocalBusiness block) and paste
this immediately **after** it, before `</head>`:

```html
    <!-- Meta Pixel Code -->
    <!-- prettier-ignore -->
    <script>
!function(f,b,e,v,n,t,s)
{if(f.fbq)return;n=f.fbq=function(){n.callMethod?
n.callMethod.apply(n,arguments):n.queue.push(arguments)};
if(!f._fbq)f._fbq=n;n.push=n;n.loaded=!0;n.version='2.0';
n.queue=[];t=b.createElement(e);t.async=!0;
t.src=v;s=b.getElementsByTagName(e)[0];
s.parentNode.insertBefore(t,s)}(window, document,'script',
'https://connect.facebook.net/en_US/fbevents.js');
fbq('init', '2994109460972476');
fbq('track', 'PageView');
    </script>
    <!-- prettier-ignore -->
    <noscript><img height="1" width="1" style="display:none"
src="https://www.facebook.com/tr?id=2994109460972476&ev=PageView&noscript=1"
/></noscript>
    <!-- End Meta Pixel Code -->
```

Keep the `<!-- prettier-ignore -->` lines. Without them `npm run format`
rewrites the snippet and the repo's `format:check` fails.

---

## If the pencil is missing

The pencil shows only when GitHub thinks you can write. Check, in order:

- **Are you signed in** as `easypessy` (the account that owns the repo)?
- **Does the repo show the file on `main` and a green "main" branch chip?**
  On a fork or a stale tab, the editor is hidden.
- Use the direct edit URL instead of navigating:
  https://github.com/easypessy/easywurld.com/edit/main/client/index.html
- If that 404s with "You need write access", grant it:
  GitHub → **Settings → Applications → Arena** → **Repository access** →
  add `easywurld.com` → **Save**. Then Arena can push the prepared commit
  `8955b61` ("Add Meta Pixel (2994109460972476) to the site head") itself.
- Still nothing? Use the upload flow above — uploads work with the same
  permissions as editing, so if upload is also blocked, the account genuinely
  lacks write access and Arena needs the grant.

## Verify after committing

1. Wait ~1 minute for the Vercel deployment on the project
   `easypessy-website-builder-portfolio` to reach **Ready**.
2. Open the site with no ad-blocker:
   https://website-builder-portfolio.vercel.app/
3. In the browser console run `fbq` — it should return a function, and
   `window.fbq.queue` should be empty (meaning the init + PageView executed).
4. In **Meta Events Manager → Test Events**, enter
   `https://website-builder-portfolio.vercel.app/` (not the github.io URL)
   and open it. `PageView` appears and the pixel moves off "Connect".

Expected result in the built output: `dist/public/index.html` contains
`fbq('init', '2994109460972476');` and the `noscript` image. Verified locally:
Prettier check passes and `npm run build` succeeds with this change.
