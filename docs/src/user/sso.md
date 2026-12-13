# How signing in to PostgSail works

PostgSail now has a single sign-in page for everything — the web app, your
dashboards, and anything we add later. You sign in once and you're in.

**Your boat is not affected.** The SignalK plugin keeps sending data exactly as
before. It has its own connection and needs nothing from you.

---

## Signing in

Three ways. Use whichever suits you.

### Google or GitHub

The quickest option. Click the button and use the account that matches the email
address your PostgSail account uses. The first time, you'll be asked to confirm
it's really you.

### Email and password

Enter the email address your PostgSail account uses, and your password.

### A passkey

Your fingerprint, your face, or your device PIN. No password to type. See
[Passkeys](#passkeys-the-easiest-way-in) below.

---

## First time on the new sign-in page?

**If your password doesn't work, you haven't done anything wrong.** Some accounts
need a password set up for the new sign-in page. It takes a minute:

1. Click **Forgot password** on the sign-in page.
2. Enter the email address your PostgSail account uses.
3. We'll email you a link. Open it and choose a password.
4. Sign in with it.

It says *reset* even though you haven't forgotten anything — it's the same
mechanism, and it's the right button to press.

If the link has expired by the time you get to it, just ask for another one.

**Or skip the password entirely.** If your PostgSail email address is a Google or
GitHub account, **Sign in with Google** or **Sign in with GitHub** works right
away with no reset needed.

---

## Passkeys — the easiest way in

A passkey replaces your password with your fingerprint, your face, or your
device's PIN. Nothing to remember, nothing to type, and nothing that can be
guessed or reused somewhere else.

Passkeys work on:

- iPhone and iPad — Face ID or Touch ID
- Mac — Touch ID
- Android — fingerprint or face
- Windows — Windows Hello
- Hardware security keys

**To set one up:** open your profile, go to **Security**, and choose to add a
passkey. Your device will ask for your fingerprint or face, and that's it.

A few things worth knowing:

- You can add **more than one** — say, your laptop and your phone.
- Apple and Google sync passkeys across your own devices, so one may be enough.
- **Keep a password or a Google/GitHub sign-in as a backup**, in case you lose or
  replace the device.

---

## Managing your account

Open your profile and go to **Security**. From there you can:

- Change your password
- Add or remove passkeys
- Connect or disconnect Google and GitHub
- See where you're currently signed in, and sign out everywhere

Changing your email address there changes the address you sign in with. Your
logbook, your boat and your history stay exactly as they are.

---

## Your dashboards

Your Grafana dashboards use the same sign-in. If you're signed in to PostgSail,
you're signed in there too.

---

## Your boat and the SignalK plugin

Nothing to do, and nothing to change. The plugin on your boat has its own
credential and is unaffected by how you sign in. If your boat was sending data
before, it still is.

---

## If something goes wrong

**My password doesn't work.**
See [First time on the new sign-in page](#first-time-on-the-new-sign-in-page)
above. Most likely your account needs a password set up for the new sign-in.

**I didn't get the email.**
Check your spam folder first. Then check you used the same email address your
PostgSail account uses — we can only send to an address we recognise, and the
page looks the same either way.

**The link in the email doesn't work.**
Links expire after a while. Ask for a new one from the sign-in page.

**I set my password but then saw an error.**
Your password was changed successfully. Go back to the sign-in page and sign in
with it.

**It says my session expired.**
Sign in again. This happens after a period of inactivity, and it's normal.

**I can't use my fingerprint when signing in.**
You need to create a passkey before you can sign in with one. Sign in the usual
way first, then add a passkey from **Security** in your profile.

---

## A note on your password

We never see it. When you sign in, your password goes to the sign-in service and
nowhere else — PostgSail itself only ever receives confirmation that it was you.
The same is true if you use Google, GitHub or a passkey.
