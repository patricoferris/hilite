(** {1 Core}*)

type error = [ `Unknown_lang of string ]
(** Error type for catching code blocks with languages not supported by the
    provided collection of textmate grammars. *)

val pp_error : Format.formatter -> error -> unit
(** A pretty printer for errors. *)

type tm_lookup_method = [ `Name | `Scope_name | `Filetype ]
(** Methods for looking up grammars, see {! TmLanguage} for the various
    functions. *)

val langs : string list
(** The list of supported languages for the default collection of textmate
    grammers used in {! src_code_to_html} if no [tm] argument is provided. The
    grammars for these languages can be found in {! Grammars}. *)

val src_code_to_pairs :
  ?escape:bool ->
  ?lookup_method:tm_lookup_method ->
  ?tm:TmLanguage.t ->
  lang:string ->
  string ->
  ((string * string) list list, [> `Unknown_lang of string ]) result
(** The same as {! src_code_to_html} except it only returns (class, content)
    pairs -- so agnostic to HTML. *)

val src_code_to_html :
  ?escape:bool ->
  ?lookup_method:tm_lookup_method ->
  ?pre_class:string ->
  ?tm:TmLanguage.t ->
  lang:string ->
  string ->
  (string, error) result
(** [src_code_to_html ~lang src] will highlight the source code [src] in
    language [lang] and return a string of HTML using span's with keyword
    classes. Each class starts with [lang] in lowercase, as in [ocaml-keyword].

    @param pre_class The class to assign the enclosing [<pre>] tag. *)

(** {1 Predefined Grammars}

    The {! Grammars} module contains some predefined grammars for OCaml-specific
    languages including OCaml itself and [dune], [opam] and interface files. *)

module Grammars : sig
  val ocaml : TmLanguage.yojson
  val ocaml_interface : TmLanguage.yojson
  val dune : TmLanguage.yojson
  val opam : TmLanguage.yojson
  val shell : TmLanguage.yojson
  val diff : TmLanguage.yojson
  val python : TmLanguage.yojson
  val go : TmLanguage.yojson
end
