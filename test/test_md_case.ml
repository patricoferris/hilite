(* Languages written with capitals. *)

let render ~mdx md =
  let options = Hilite_markdown.Options.(set_ocaml_mdx_syntax mdx default) in
  match
    Cmarkit.Doc.of_string md
    |> Hilite_markdown.transform ~options
    |> Cmarkit_html.of_doc ~safe:false
  with
  | html -> print_string html
  | exception Invalid_argument msg -> Printf.printf "Invalid_argument %S\n" msg

let () =
  render ~mdx:false "```OCaml\nlet x = 1\n```\n";
  render ~mdx:true "```OCaml\n# 1 + 1;;\n- : int = 2\n```\n"

let () =
  Hilite.src_code_to_html ~lang:"Go" "x := 1" |> Result.get_ok |> print_endline
