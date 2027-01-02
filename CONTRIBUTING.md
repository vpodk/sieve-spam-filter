# Contributing

Thanks for your help. This repo is a simple block list in one Sieve file.

## Add a spam domain

1. Fork the repo.
2. Edit `spam.sieve`. Add one line, for example `"example.com",`.
   - Use the domain only. Do not add `@`, `*.` or `*@`.
   - Put the line in the sorted position in the correct letter group. If the group is missing, add it, for example `# Q`. The list is sorted A to Z.
   - Keep the quotes and the comma.
   - Do not add a domain that is already in the list.
3. Paste the whole file into your mail settings.
4. Open a pull request. In the text, say which domain you added.

## Screenshot

Add a screenshot of the spam mail. It shows the email body to reviewers.
Remove PII (personal identifiable information) before you post it. Attach
the image to the pull request. Do not commit it to the repo.

## Remove a domain

Open a pull request that deletes the line. In the text, say why. A domain can
go if it is a real sender or if it sends wanted mail.

## Report a problem

Open an issue. Say the domain and what went wrong. Do not paste private mail
content, addresses or names. Do not share personal data.

## Rules

- One domain per line. No duplicates.
- No personal data in commits, issues or pull requests.
- By contributing, you agree that your change is released under the MIT
  License (see [LICENSE](LICENSE)).
