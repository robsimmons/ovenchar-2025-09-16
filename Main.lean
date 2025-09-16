import Untitled
open Verso
open Verso.Genre.Manual
/-
open Verso.Genre.Blog.Site.Syntax

def main := Genre.Blog.blogMain Genre.Blog.Theme.default <| site Untitled /
  static "static" ← "static_files"
-/

def config : Config where
   extraCss := ["html { background-color: blue; }"]
   extraCssFiles := #[("foo.css", "html { color: red; }")]

def main := Genre.Manual.manualMain (%doc Untitled) (config := config)
