# sieve-spam-filter

A custom [Sieve filter](https://proton.me/support/sieve-advanced-custom-filters) for Proton Mail. It sends mail from listed sender domains to the Spam folder.

## Files

- [spam.sieve](spam.sieve) - the filter. Copy all of it into your mail settings.
- [README.md](README.md) - this file.
- [CONTRIBUTING.md](CONTRIBUTING.md) - how to add or remove a domain.
- [LICENSE](LICENSE) - MIT.

## Use the filter

1. Open [spam.sieve](spam.sieve) and copy all of it:

<img width="956" height="281" alt="GitHub page for spam.sieve with the Copy raw file button" src="https://github.com/user-attachments/assets/1a2fac35-dedb-477d-8279-0de23f9c7c6b">

<p> </p>

2. In Proton Mail, open [Settings > Filters](https://account.proton.me/u/0/mail/filters):

<img width="956" height="279" alt="Proton Mail Filters page with Add sieve filter and Edit Sieve buttons" src="https://github.com/user-attachments/assets/a1c9eb28-ade4-4a41-9d3d-3dd6d49f06f7">

3. To add a new filter, click `Add sieve filter`. To update an existing filter, click `Edit Sieve`.
4. Paste the code into the box and save. For an existing filter, replace all the code.

The filter uses the headers `X-Original-Sender` and `From`. It checks the
domain of the sender address with the Sieve `address :domain` test and moves
the message with `fileinto "Spam"`.

This test works when the sender has a display name, for example
`From: Shop <news@example.com>`. It checks the domain `example.com`.

## Add or remove a domain

You have two ways:

- Open a new [issue](https://github.com/vpodk/sieve-spam-filter/issues/new/choose)
  and fill the form. No coding needed.
- Open a pull request. Edit `spam.sieve` and keep the list sorted in its letter groups.
  See [CONTRIBUTING.md](CONTRIBUTING.md).

To edit `spam.sieve` directly:

1. Add or remove one line in the correct letter group, for example `"example.com"`.
   Use the domain only. Do not add `@` or `*.`. Keep the quotes and the
   comma between items.
2. Paste the new code into your filter.

Do not add the same domain twice. The list is sorted in letter groups. New domains are easy to find.

## Notes

- The filter only moves mail. It does not delete it.
- Check the Spam folder for false positives.
- The filter checks the sender address in `From` and `X-Original-Sender`.
  A different header, such as `Reply-To`, is not checked.
- Not affiliated with Proton AG. Proton Mail is a trademark of Proton AG.

## Contributing

To add or remove a domain, open a
[new issue](https://github.com/vpodk/sieve-spam-filter/issues/new/choose)
or a pull request. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT. See [LICENSE](LICENSE).
