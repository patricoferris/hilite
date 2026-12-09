(lang dune 3.8)

(name hilite)

(generate_opam_files true)

(source
 (uri git+https://git.sirref.org/hilite.git))

(bug_reports https://github.com/patricoferris/hilite)

(homepage https://patrick.sirref.org/hilite)

(cram enable)

(using mdx 0.4)

(license ISC)

(authors "Patrick Ferris")

(maintainers "patrick@sirref.org")

(package
 (name hilite)
 (synopsis "Build-time syntax highlighting")
 (tags ("syntax" "highlighting"))
 (description
  "An extensible library that uses textmate grammars to syntax highlight source code.")
 (depends
   ocaml
  (mdx (and (>= 2.4.1) :with-test))
  (cmarkit (and (>= 0.3.0) :with-test))
  (re (and (>= 1.14.0) :with-test))
  (textmate-language (>= 0.3.3)))
 (depopts
  (re (>= 1.14.0))
  (cmarkit (>= 0.3.0)))
)
