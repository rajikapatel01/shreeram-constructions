# Shreeram Constructions

Website for Shreeram Constructions — civil and building contractors in Bhopal, Madhya Pradesh,
taking construction work on contract **with material**.

**Proprietor:** Ram Lakhan Patel · Misrod, Bhopal, Madhya Pradesh

A single self-contained `index.html`. All CSS and JavaScript are inline. No build step, no
framework, no dependencies — Vercel serves it as a static file.

## Files

| | |
|---|---|
| `index.html` | The entire website |
| `robots.txt` | Crawler rules |
| `sitemap.xml` | For Google Search Console |
| `vercel.json` | Static hosting config + security headers |
| `setup.sh` | Re-writes your phone/email/address across every file at once |
| `.template/` | Pristine copies with `{{TOKENS}}` — `setup.sh` rebuilds from these |

## Changing your contact details

```bash
bash setup.sh
```

It asks for the proprietor's name, both mobile numbers, email, city, state, address, PIN and
domain, then writes them into every place they appear: the visible page, the browser tab title,
the Google meta description, the structured data, the sitemap and robots.txt. It warns you if a
mobile number isn't 10 digits.

Commit and push after running it — Vercel redeploys automatically.

## Still to fix

1. **The second number `945-372-388` is only 9 digits.** Its call link will not connect.
   Re-run `setup.sh` with the full 10-digit number.
2. **Confirm the email.** `ram.lakhanp1973@gmail.com` — the original had `gmai.com`, assumed a typo.
3. **PIN 462047 and the map coordinates are estimates** for Misrod. Google Maps uses these to
   place the business, so put in the real ones.
4. **The contact form doesn't deliver yet.** It validates, then falls back to opening the
   visitor's email app. To get enquiries in the inbox: sign up free at <https://formspree.io>,
   create a form, and paste the endpoint into `const ENDPOINT = "";` in `index.html`.

## SEO

Built in: LocalBusiness/GeneralContractor structured data (address, geo, both phone numbers,
hours, 10-service catalogue), FAQPage schema, Open Graph and Twitter cards, sitemap, robots.txt,
semantic headings, descriptive alt text, lazy-loaded images.

Not built in, and it matters more than any of the above:

1. **Create a Google Business Profile** — <https://business.google.com>. Free. For a local
   contractor this outranks the website itself; it's what puts you in the map results.
2. **Collect real Google reviews.** The single biggest local ranking factor.
3. **Submit `sitemap.xml`** to <https://search.google.com/search-console>.
4. **Replace the stock photos with real project photos.** Name them descriptively
   (`rcc-slab-misrod-2026.jpg`, not `IMG_4471.jpg`).
5. **List on JustDial, IndiaMART and Sulekha** with the exact same name, address and phone.
   Inconsistency across listings actively hurts local ranking.

## Photos

Stock photography from [Unsplash](https://unsplash.com/license) — free for commercial use, no
attribution required, no fee. Hotlinked from Unsplash's CDN, which they permit.

## Local preview

```bash
python3 -m http.server 8080
```
Then open <http://127.0.0.1:8080/>.
