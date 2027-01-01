# sieve-spam-filter

A custom [Sieve filter](https://proton.me/support/sieve-advanced-custom-filters) for Proton Mail. It sends mail from listed sender domains to the Spam folder.

## Files

- [spam.sieve](spam.sieve) - the filter. Copy all of it into your mail settings.
- [README.md](README.md) - this file.
- [CONTRIBUTING.md](CONTRIBUTING.md) - how to add or remove a domain.
- [LICENSE](LICENSE) - MIT.

## Use the filter

<img width="956" height="356" alt="Proton Mail Filters page with Add sieve filter and Edit Sieve buttons" src="https://github.com/user-attachments/assets/aa3d6653-8fa3-4c0c-81b3-2874bf60689a">

1. Open [spam.sieve](spam.sieve) and copy all of it.
2. In Proton Mail, open [Settings > Filters](https://account.proton.me/u/0/mail/filters).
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
- Open a pull request. Edit `spam.sieve` and keep the list sorted.
  See [CONTRIBUTING.md](CONTRIBUTING.md).

To edit `spam.sieve` directly:

1. Add or remove one line in the list, for example `"example.com"`.
   Use the domain only. Do not add `@` or `*.`. Keep the quotes and the
   comma between items.
2. Paste the new code into your filter.

Do not add the same domain twice. The list is sorted. New domains are easy
to find.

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
