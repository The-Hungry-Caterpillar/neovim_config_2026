; extends

; R section headings surrounded by ===== or ----- separators

(_
  (comment) @separator
  .
  (comment) @name @symbol
  .
  (comment) @closing_separator

  (#match? @separator "^#\\s*[-=]{5,}\\s*$")
  (#match? @closing_separator "^#\\s*[-=]{5,}\\s*$")

  ; Exclude empty headings and table-style column labels
  (#match? @name "^#\\s*[A-Za-z]")
  (#not-match? @name "  +")

  ; Remove the leading comment marker from the outline label
  (#gsub! @name "^#%s*" "")

  ; Represent headings as navigable symbols
  (#set! "kind" "Module")
)
