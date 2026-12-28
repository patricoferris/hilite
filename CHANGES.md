## Unreleased

- Lowercase the language in class names, so that MDX mode accepts blocks labelled OCaml (#38, @cuihtlauac)

## v0.6.0 (2026-12-09) Belfast, UK

- Add an optional argument for supplying a class for `<pre>` elements (#33, @patricoferris)
- Make `Hilite_markdown.transform` support ocaml-mdx syntax (#31, @patricoferris)
- Add python and go syntaxes to the library (#30, @patricoferris)

## v0.5.0 (31/03/2024) Cambridge, UK

- Allow users to supply their own grammars and bypass the built-in ones (#19, @patricoferris)
- Separate markdown package into an optional `hilite.markdown` package (#18, @patricoferris)

## v0.4.0 (18/11/2023) Cambridge, UK

- Use cmarkit as the markdown library instead of omd (#11, @patricoferris with help from @oyenuga17)

## v0.3.0 (28/07/2023)

- Remove Yojson dependency (#12, @panglesd)
- Add support for `diff` language (#10, @tmattio)

  The syntax is coming from the [official
  repository](https://github.com/microsoft/vscode-textmate/blob/main/test-cases/themes/syntaxes/diff.tmLanguage)
  and has been converted to JSON using the
  [Textmate Languages VSCode extension](https://marketplace.visualstudio.com/items?itemName=Togusa09.tmlanguage)

## v0.2.0 (29/11/2022) Cambridge, UK

- Escape HTML entities (#5, @cuihtlauac)

## v0.1.1 (23/11/2022) Cambridge, UK

- Add shell script syntax highlighting (#4, @patricoferris)

## v0.1.0 (13/04/2022)

- Initial public release
