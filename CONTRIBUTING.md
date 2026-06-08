# Contributing

This is the public home for Lirovo. The Lirovo service source code is not hosted here, so the best way to contribute is through issues and examples.

## Open an issue

Start from the [issue templates](../../issues/new/choose):

- **Bug report** when something does not work the way it should. A trace ID (`x-lirovo-request-id` from any API response) makes it much faster to debug.
- **Feature request** for a new capability. Lead with the problem.
- **Schema / extraction request** for "can Lirovo extract X from Y?". These feed our eval fixture library directly, so concrete schemas and short public video samples are gold.
- **Documentation** for fixes to [docs.lirovo.ai](https://docs.lirovo.ai).

Search existing issues first so we can consolidate rather than duplicate.

## Contribute an example

Pull requests that add or improve runnable examples under [`examples/`](examples/) are welcome. Keep them small, self-contained, and runnable with only a `LIROVO_API_KEY`. Match the style of the existing examples and avoid adding heavy dependencies.

## Security

Never report a vulnerability in a public issue or PR. See [SECURITY.md](SECURITY.md).

## Conduct

Be respectful and constructive. Spam, harassment, and bad-faith reports will be closed.
