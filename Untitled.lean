import VersoManual

open Verso.Genre.Manual
open Verso.Code.External

-- This is the source of code examples to be shown in the document. It should be relative to the
-- current Lake workspace. One good way to set up the files is in a Git repository that contains one
-- Lake package for example code and another for the docs, as sibling directories.
set_option verso.exampleProject "documented-package"

-- This is the module that will be consulted for example code. It can be overridden using the
-- `(module := ...)` argument to most elements that show code.
set_option verso.exampleModule "Zippers"

#doc (Verso.Genre.Manual) "Zippers are bugs" =>
%%%
authors := ["David Thrane Christiansen"]
shortTitle := "Zippers"
%%%

{index}[example]

Here's an example project

dfsa {anchorTerm Zipper}`α`

```anchor Zipper
class Zipper
    (α : outParam (Type u)) (δ : outParam (Type w))
    (ζ : Type v) where
  move : ζ → δ → Option ζ
  close : ζ → α
  init : α → ζ
```

```anchor ex2
#eval show Option (List Nat) from do
  let z ← z1 ⇰ .right
  let z ← z ⇰ .right
  let z := z.add 3
  pure z.close
```
```anchorInfo ex2
some [1, 2, 3, 4]
```

