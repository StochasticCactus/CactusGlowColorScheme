" =============================================================================
" Name:        Cactus Glow
" Description: A cozy, warm dark scheme blending Gruvbox Material's earthy
"              warmth, Monokai's syntax roles, and Firefly Pro's soft glow.
"              Tuned for C, C++, Fortran and Python (plain Vim regex syntax),
"              with Bash and friends along for the ride.
" Author:      CactusScheme
" License:     MIT
" Revision:    v1.1 — function-calls-via-paren gold, PascalCase heuristic.
" Revision:    v1.2 — strings back on green.
" Revision:    v2.0 — calm rebalance:
"              * ~10 accent hues, each with ONE meaning (near-twins merged)
"              * saturation softened ~20%, very little bold
"              * green is now ONLY for functions (Monokai DNA);
"                strings moved to warm straw (Monokai DNA); mint/teal folded
"                into a single aqua used only for "meta" things
"              * types/classes/namespaces unified in blue (Monokai DNA,
"                built-in types italic)
"              * every color carries its own 256-color value
"              * Vim regex groups checked against the real syntax files
" =============================================================================
"
"  COLOR MEANINGS (one hue = one idea)
"  -----------------------------------
"   pink    keywords, control flow, operators, booleans/None,
"           storage modifiers (italic)
"   coral   function parameters (italic)
"   orange  things after a dot / -> / %  (members, methods)
"   green   functions: calls plain, definitions bold
"           (def foo, int foo(...), subroutine foo, call foo)
"   straw   strings, characters
"   gold    UI highlights only (search, current line nr, todo)
"   aqua    meta: preprocessor, #include, import/use, decorators, escapes
"   blue    types, classes, namespaces, modules, self/this
"   purple  numbers, constants, ALL_CAPS macros/constants
"   orchid  built-in / standard-library functions and objects
"   cream   text and plain variables (soft Gruvbox Material cream)
" =============================================================================

hi clear
if exists("syntax_on")
    syntax reset
endif
let g:colors_name = "cactus-glow"
set background=dark

" =============================================================================
"  THE PALETTE   [ gui hex, 256-color index ]
" =============================================================================
" Backgrounds (warm dark — Gruvbox DNA)
let s:bg          = ["#1c1b19", 234]
let s:bg_alt      = ["#151412", 233]
let s:bg_dim      = ["#242321", 235]
let s:bg_hl       = ["#2e2c29", 236]
let s:bg_visual   = ["#3b3735", 237]
let s:bg_menu     = ["#2a2826", 235]

" Foregrounds (warm cream)
let s:fg          = ["#d4be98", 180]   " softer than v1 (#ffe0cc)
let s:fg_alt      = ["#c4b9a7", 250]
let s:fg_dim      = ["#8a8070", 244]

" Line numbers / gutter
let s:line_nr     = ["#5a534a", 240]
let s:line_nr_cur = ["#a89c8c", 247]

" Syntax accents (softened)
let s:pink        = ["#F0527A", 204]   " keywords, operators       (Monokai)
let s:coral       = ["#F5A097", 217]   " parameters                (Firefly)
let s:orange      = ["#F28B46", 208]   " members, methods          (Monokai)
let s:gold        = ["#F7B552", 214]   " UI highlights             (Gruvbox/Firefly)
let s:straw       = ["#E5DA8F", 186]   " strings                   (Monokai)
let s:green       = ["#9FCF5F", 149]   " functions                 (Monokai)
let s:aqua        = ["#5FC9C2", 80]    " meta / preprocessor       (Gruvbox/Firefly)
let s:blue        = ["#6FA9F0", 75]    " types, classes            (Monokai/Firefly)
let s:purple      = ["#AE95F7", 141]   " numbers, constants        (Monokai)
let s:orchid      = ["#E57AC8", 176]   " built-ins / std library   (Firefly)
let s:sand        = ["#d4be98", 180]   " variables (same as text)
let s:comment     = ["#7d7360", 243]   " comments (readable, calm)
let s:delimiter   = ["#9a8a78", 245]   " punctuation

" Diff / diagnostic
let s:diff_add    = ["#2a3a1e", 22]
let s:diff_change = ["#3a3520", 58]
let s:diff_delete = ["#3c1f1e", 52]
let s:error       = ["#F2504B", 203]
let s:warn        = ["#F7B552", 214]
let s:info        = ["#6FA9F0", 75]
let s:none        = ["NONE", "NONE"]

" =============================================================================
"  HELPER — s:hi(group, fg, bg [, style])
"  fg / bg are palette entries (or s:none); style is e.g. "bold,italic".
"  Sets gui and cterm together so 256-color terminals get the full scheme.
" =============================================================================
function! s:hi(group, fg, bg, ...)
    let l:style = a:0 >= 1 ? a:1 : "NONE"
    execute "hi " . a:group
                \ . " guifg=" . a:fg[0] . " ctermfg=" . a:fg[1]
                \ . " guibg=" . a:bg[0] . " ctermbg=" . a:bg[1]
                \ . " gui=" . l:style . " cterm=" . l:style
endfunction

let s:n = s:none

" =============================================================================
"  1. UI ELEMENTS
" =============================================================================
call s:hi("Normal",       s:fg,       s:bg)
call s:hi("NormalFloat",  s:fg,       s:bg_menu)
call s:hi("NormalNC",     s:fg_alt,   s:bg)
" Aqua cursor: the one cool spot on a warm screen — easy to find again
call s:hi("Cursor",       s:bg,       s:aqua)
call s:hi("iCursor",      s:bg,       s:aqua)
call s:hi("lCursor",      s:bg,       s:aqua)
call s:hi("CursorLine",   s:n,        s:bg_dim)
call s:hi("CursorColumn", s:n,        s:bg_dim)
call s:hi("CursorLineNr", s:gold,     s:bg_dim)
call s:hi("LineNr",       s:line_nr,  s:n)
call s:hi("SignColumn",   s:fg,       s:bg)
call s:hi("FoldColumn",   s:line_nr,  s:bg)
call s:hi("Folded",       s:comment,  s:bg_dim)
call s:hi("VertSplit",    s:bg_hl,    s:bg)
call s:hi("WinSeparator", s:bg_hl,    s:bg)
call s:hi("ColorColumn",  s:n,        s:bg_dim)
call s:hi("Visual",       s:n,        s:bg_visual)
call s:hi("VisualNOS",    s:n,        s:bg_visual)
call s:hi("Search",       s:bg,       s:gold)
call s:hi("IncSearch",    s:bg,       s:coral)
call s:hi("CurSearch",    s:bg,       s:orange)
" Matching bracket: highlighted text, not a solid block (less flicker)
call s:hi("MatchParen",   s:gold,     s:bg_visual,    "bold")

" Status / Tab lines
call s:hi("StatusLine",   s:fg_alt,   s:bg_hl)
call s:hi("StatusLineNC", s:fg_dim,   s:bg_dim)
call s:hi("TabLine",      s:fg_dim,   s:bg_dim)
call s:hi("TabLineSel",   s:gold,     s:bg_hl,        "bold")
call s:hi("TabLineFill",  s:n,        s:bg_alt)
call s:hi("WildMenu",     s:bg,       s:gold)
call s:hi("Title",        s:gold,     s:n,            "bold")

" Popup menu
call s:hi("Pmenu",        s:fg_alt,   s:bg_menu)
call s:hi("PmenuSel",     s:bg,       s:gold)
call s:hi("PmenuSbar",    s:n,        s:bg_dim)
call s:hi("PmenuThumb",   s:n,        s:fg_dim)

" Messages & diagnostics
call s:hi("ModeMsg",      s:gold,     s:n)
call s:hi("MoreMsg",      s:green,    s:n)
call s:hi("Question",     s:aqua,     s:n)
call s:hi("WarningMsg",   s:warn,     s:n,            "bold")
call s:hi("ErrorMsg",     s:error,    s:bg,           "bold")
call s:hi("Error",        s:error,    s:diff_delete)
call s:hi("NonText",      s:bg_hl,    s:n)
call s:hi("SpecialKey",   s:bg_hl,    s:n)
call s:hi("Conceal",      s:fg_dim,   s:n)
call s:hi("Directory",    s:blue,     s:n,            "bold")
call s:hi("EndOfBuffer",  s:bg_dim,   s:n)

" Diff highlighting
call s:hi("DiffAdd",      s:n,        s:diff_add)
call s:hi("DiffChange",   s:n,        s:diff_change)
call s:hi("DiffDelete",   s:coral,    s:diff_delete)
call s:hi("DiffText",     s:bg,       s:gold,         "bold")

" Spell
if has("spell")
    execute "hi SpellBad   gui=undercurl guisp=" . s:error[0]  . " cterm=underline ctermbg=" . s:diff_delete[1]
    execute "hi SpellCap   gui=undercurl guisp=" . s:blue[0]   . " cterm=underline ctermbg=17"
    execute "hi SpellLocal gui=undercurl guisp=" . s:aqua[0]   . " cterm=underline ctermbg=23"
    execute "hi SpellRare  gui=undercurl guisp=" . s:purple[0] . " cterm=underline ctermbg=53"
endif

" =============================================================================
"  2. GENERAL SYNTAX GROUPS (the backbone)
" =============================================================================

" --- Comments ---
call s:hi("Comment",        s:comment,    s:n,  "italic")
call s:hi("SpecialComment", s:comment,    s:n,  "bold,italic")

" --- Constants & Literals ---
call s:hi("Constant",       s:purple,     s:n)
call s:hi("Number",         s:purple,     s:n)
call s:hi("Float",          s:purple,     s:n)
call s:hi("Boolean",        s:pink,       s:n)
call s:hi("Character",      s:straw,      s:n)
call s:hi("String",         s:straw,      s:n)
call s:hi("SpecialChar",    s:aqua,       s:n)

" --- Identifiers ---
call s:hi("Identifier",     s:sand,       s:n)
call s:hi("Function",       s:green,      s:n,  "bold")

" --- Statements / Keywords ---
call s:hi("Statement",      s:pink,       s:n)
call s:hi("Conditional",    s:pink,       s:n)
call s:hi("Repeat",         s:pink,       s:n)
call s:hi("Label",          s:pink,       s:n)
call s:hi("Operator",       s:pink,       s:n)
call s:hi("Keyword",        s:pink,       s:n)
call s:hi("Exception",      s:pink,       s:n)

" --- Preprocessor (aqua = meta / compile-time) ---
call s:hi("PreProc",        s:aqua,       s:n)
call s:hi("Include",        s:aqua,       s:n)
call s:hi("Define",         s:aqua,       s:n)
call s:hi("Macro",          s:aqua,       s:n)
call s:hi("PreCondit",      s:aqua,       s:n)

" --- Types (blue; built-in types italic, Monokai style) ---
call s:hi("Type",           s:blue,       s:n,  "italic")
call s:hi("StorageClass",   s:pink,       s:n,  "italic")
" struct / class / enum / union — block openers get the only bold keywords
call s:hi("Structure",      s:pink,       s:n,  "bold")
call s:hi("Typedef",        s:pink,       s:n,  "bold")

" --- Special ---
call s:hi("Special",        s:aqua,       s:n)
call s:hi("Tag",            s:pink,       s:n)
call s:hi("Delimiter",      s:delimiter,  s:n)
call s:hi("Debug",          s:coral,      s:n)

" --- Misc ---
call s:hi("Underlined",     s:blue,       s:n,  "underline")
call s:hi("Ignore",         s:fg_dim,     s:n)
call s:hi("Todo",           s:bg,         s:gold,  "bold")

" --- Custom roles shared by the language heuristics below ---
call s:hi("CactusFuncDef",  s:green,      s:n,  "bold")
call s:hi("CactusFuncCall", s:green,      s:n)
call s:hi("CactusMember",   s:orange,     s:n)
call s:hi("CactusMethod",   s:orange,     s:n)
call s:hi("CactusUserType", s:blue,       s:n)
call s:hi("CactusNamespace",s:blue,       s:n)
call s:hi("CactusConstant", s:purple,     s:n)
call s:hi("CactusBuiltin",  s:orchid,     s:n)
call s:hi("CactusSelf",     s:blue,       s:n,  "italic")
call s:hi("CactusParam",    s:coral,      s:n,  "italic")

" =============================================================================
"  3. LANGUAGE-SPECIFIC GROUPS
"     (names checked against $VIMRUNTIME/syntax/{c,cpp,fortran,python}.vim)
" =============================================================================

" ---------------------------------------------------------------------------
"  C / C++
" ---------------------------------------------------------------------------
call s:hi("cInclude",          s:aqua,      s:n)
call s:hi("cIncluded",         s:straw,     s:n,  "italic")
call s:hi("cPreProc",          s:aqua,      s:n)
call s:hi("cDefine",           s:aqua,      s:n)
call s:hi("cPreCondit",        s:aqua,      s:n)
call s:hi("cPreConditMatch",   s:aqua,      s:n)
call s:hi("cCppOutWrapper",    s:aqua,      s:n)

call s:hi("cType",             s:blue,      s:n,  "italic")
call s:hi("cStorageClass",     s:pink,      s:n,  "italic")
call s:hi("cStructure",        s:pink,      s:n,  "bold")
call s:hi("cTypedef",          s:pink,      s:n,  "bold")
call s:hi("cConstant",         s:purple,    s:n)

call s:hi("cStatement",        s:pink,      s:n)
call s:hi("cConditional",      s:pink,      s:n)
call s:hi("cRepeat",           s:pink,      s:n)
call s:hi("cLabel",            s:pink,      s:n)
call s:hi("cUserLabel",        s:pink,      s:n)
call s:hi("cOperator",         s:pink,      s:n)

call s:hi("cString",           s:straw,     s:n)
call s:hi("cCppString",        s:straw,     s:n)
call s:hi("cCharacter",        s:straw,     s:n)
call s:hi("cNumber",           s:purple,    s:n)
call s:hi("cFloat",            s:purple,    s:n)
call s:hi("cOctal",            s:purple,    s:n)
call s:hi("cOctalZero",        s:purple,    s:n)
call s:hi("cFormat",           s:aqua,      s:n)
call s:hi("cSpecial",          s:aqua,      s:n)
call s:hi("cSpecialCharacter", s:aqua,      s:n)

call s:hi("cppType",           s:blue,      s:n,  "italic")
call s:hi("cppStatement",      s:pink,      s:n)
call s:hi("cppAccess",         s:pink,      s:n)
call s:hi("cppModifier",       s:pink,      s:n,  "italic")
call s:hi("cppStorageClass",   s:pink,      s:n,  "italic")
call s:hi("cppStructure",      s:pink,      s:n,  "bold")
call s:hi("cppBoolean",        s:pink,      s:n)
call s:hi("cppConstant",       s:purple,    s:n)
call s:hi("cppCast",           s:pink,      s:n)
call s:hi("cppOperator",       s:pink,      s:n)
call s:hi("cppExceptions",     s:pink,      s:n)
call s:hi("cppModule",         s:aqua,      s:n)
call s:hi("cppRawString",      s:straw,     s:n)
call s:hi("cppRawStringDelimiter", s:delimiter, s:n)
call s:hi("cppNumber",         s:purple,    s:n)
call s:hi("cppFloat",          s:purple,    s:n)

" Heuristic groups (see the autocmds in section 4)
hi! link cUserType     CactusUserType
hi! link cCustomFunc   CactusFuncCall
hi! link cFuncDef      CactusFuncDef
hi! link cMethodCall   CactusMethod
hi! link cArrowMethod  CactusMethod
hi! link cMember       CactusMember
hi! link cAllCaps      CactusConstant
hi! link cppNamespace  CactusNamespace
hi! link cppStdObject  CactusBuiltin
hi! link cppStdType    CactusUserType
call s:hi("cppScopeRes", s:delimiter, s:n)
call s:hi("cArithOp",    s:pink,      s:n)

" ---------------------------------------------------------------------------
"  FORTRAN
" ---------------------------------------------------------------------------
" integer, real, double precision, character, logical, complex, type(...)
call s:hi("fortranType",           s:blue,      s:n,  "italic")
call s:hi("fortranTypeR",          s:blue,      s:n,  "italic")
call s:hi("fortranTypeOb",         s:blue,      s:n,  "italic")
call s:hi("fortranTypeCUDA",       s:blue,      s:n,  "italic")
" kind=, len=, intent(in), dimension(:), allocatable, pointer, target ...
call s:hi("fortranAttribute",      s:pink,      s:n,  "italic")
call s:hi("fortranStorageClass",   s:pink,      s:n,  "italic")
call s:hi("fortranStorageClassR",  s:pink,      s:n,  "italic")
call s:hi("fortranStorageClassOb", s:pink,      s:n,  "italic")

" program / module / subroutine / function / end ... — big block openers
call s:hi("fortranUnitHeader",     s:pink,      s:n,  "bold")
call s:hi("fortranUnitHeaderOb",   s:pink,      s:n,  "bold")
call s:hi("fortranEndStatement",   s:pink,      s:n,  "bold")

" Control flow & other keywords
call s:hi("fortranConditional",    s:pink,      s:n)
call s:hi("fortranRepeat",         s:pink,      s:n)
call s:hi("fortranRepeatR",        s:pink,      s:n)
call s:hi("fortranKeyword",        s:pink,      s:n)
call s:hi("fortranImageControl",   s:pink,      s:n)
call s:hi("fortranOperator",       s:pink,      s:n)
call s:hi("fortranOperatorR",      s:pink,      s:n)
call s:hi("fortranBoolean",        s:pink,      s:n)

" I/O statements (read, write, print, open, close) — built-in like print()
call s:hi("fortranReadWrite",      s:orchid,    s:n)
call s:hi("fortranIO",             s:orchid,    s:n)
call s:hi("fortranIOR",            s:orchid,    s:n)
" Intrinsics (sin, sqrt, size, allocated, matmul ...)
call s:hi("fortranIntrinsic",      s:orchid,    s:n)
call s:hi("fortranIntrinsicR",     s:orchid,    s:n)
call s:hi("fortranIntrinsicOb",    s:orchid,    s:n)
call s:hi("fortranExtraIntrinsic", s:orchid,    s:n)

" Names: subroutine/function names are definitions (green bold);
" `call foo` is a call (green); module/program names are blue (heuristic)
call s:hi("fortranUnitName",       s:green,     s:n,  "bold")
call s:hi("fortranCalled",         s:green,     s:n)
call s:hi("fortranConstructName",  s:sand,      s:n)
hi! link fortranModuleName CactusNamespace
hi! link fortranMember     CactusMember

" use / include, OpenMP, preprocessor
call s:hi("fortranInclude",        s:aqua,      s:n)
call s:hi("fortranUse",            s:aqua,      s:n)
call s:hi("fortranImplicitNone",   s:pink,      s:n)
call s:hi("fortranOpenMP",         s:aqua,      s:n,  "italic")
call s:hi("fortranPreCondit",      s:aqua,      s:n)
call s:hi("fortranCPP",            s:aqua,      s:n)

" Literals
call s:hi("fortranString",         s:straw,     s:n)
call s:hi("fortranStringCUDA",     s:straw,     s:n)
call s:hi("fortranNumber",         s:purple,    s:n)
call s:hi("fortranFloat",          s:purple,    s:n)
call s:hi("fortranFloatIll",       s:purple,    s:n)
call s:hi("fortranBinary",         s:purple,    s:n)
call s:hi("fortranOctal",          s:purple,    s:n)
call s:hi("fortranHex",            s:purple,    s:n)
call s:hi("fortranConstant",       s:purple,    s:n)
call s:hi("fortranFormatSpec",     s:aqua,      s:n)
call s:hi("fortranLabelNumber",    s:purple,    s:n)
call s:hi("fortranTarget",         s:purple,    s:n)

" Comments & misc
call s:hi("fortranComment",        s:comment,   s:n,  "italic")
call s:hi("fortranMultiComments",  s:comment,   s:n,  "italic")
call s:hi("fortranSerialNumber",   s:comment,   s:n,  "italic")
call s:hi("fortranContinueMark",   s:delimiter, s:n)
call s:hi("fortranTodo",           s:bg,        s:gold,  "bold")
call s:hi("fortranObsolescent",    s:fg_dim,    s:n,  "italic")
call s:hi("fortranParenError",     s:error,     s:n)
call s:hi("fortranLabelError",     s:error,     s:n)
call s:hi("fortranTab",            s:n,         s:diff_delete)

" ---------------------------------------------------------------------------
"  PYTHON  (base syntax + vim-python/python-syntax plugin groups)
" ---------------------------------------------------------------------------
call s:hi("pythonStatement",    s:pink,      s:n)
call s:hi("pythonConditional",  s:pink,      s:n)
call s:hi("pythonRepeat",       s:pink,      s:n)
call s:hi("pythonException",    s:pink,      s:n)
call s:hi("pythonOperator",     s:pink,      s:n)
call s:hi("pythonAsync",        s:pink,      s:n,  "italic")
hi! link pythonDefKeyword Structure

call s:hi("pythonInclude",      s:aqua,      s:n)
call s:hi("pythonImport",       s:aqua,      s:n)

" def foo  -> green bold definition;  class Foo -> blue
call s:hi("pythonFunction",     s:green,     s:n,  "bold")
hi! link pythonClassName CactusUserType
hi! link pythonClass     CactusUserType

" Decorators are meta, like preprocessor
call s:hi("pythonDecorator",    s:aqua,      s:n,  "italic")
call s:hi("pythonDecoratorName",s:aqua,      s:n,  "italic")
call s:hi("pythonDottedName",   s:aqua,      s:n,  "italic")

" Built-ins
call s:hi("pythonBuiltin",      s:orchid,    s:n)
call s:hi("pythonBuiltinFunc",  s:orchid,    s:n)
call s:hi("pythonBuiltinObj",   s:orchid,    s:n)
call s:hi("pythonBuiltinType",  s:blue,      s:n,  "italic")
call s:hi("pythonExceptions",   s:blue,      s:n)

" self / cls, True/False/None
hi! link pythonSelf     CactusSelf
hi! link pythonClassVar CactusSelf
call s:hi("pythonBoolean",      s:pink,      s:n)
call s:hi("pythonNone",         s:pink,      s:n)
hi! link pythonAllCaps  CactusConstant

" Strings
call s:hi("pythonString",       s:straw,     s:n)
call s:hi("pythonRawString",    s:straw,     s:n)
call s:hi("pythonQuotes",       s:straw,     s:n)
call s:hi("pythonTripleQuotes", s:straw,     s:n)
call s:hi("pythonFString",      s:straw,     s:n)
call s:hi("pythonBytes",        s:straw,     s:n)
call s:hi("pythonEscape",       s:aqua,      s:n)
call s:hi("pythonBytesEscape",  s:aqua,      s:n)
call s:hi("pythonStrFormat",    s:aqua,      s:n)
call s:hi("pythonStrFormatting",s:aqua,      s:n)
call s:hi("pythonStrTemplate",  s:aqua,      s:n)
call s:hi("pythonStrInterpRegion", s:fg,     s:n)
call s:hi("pythonDocstring",    s:comment,   s:n,  "italic")
call s:hi("pythonDoctest",      s:comment,   s:n,  "italic")
call s:hi("pythonDoctestValue", s:comment,   s:n)

" Numbers
call s:hi("pythonNumber",       s:purple,    s:n)
call s:hi("pythonFloat",        s:purple,    s:n)
call s:hi("pythonHexNumber",    s:purple,    s:n)
call s:hi("pythonOctNumber",    s:purple,    s:n)
call s:hi("pythonBinNumber",    s:purple,    s:n)

" Heuristic groups (section 4)
hi! link pythonUserType   CactusUserType
hi! link pythonFuncCall   CactusFuncCall
hi! link pythonMethodCall CactusMethod
hi! link pythonMember     CactusMember
hi! link pythonParam      CactusParam

call s:hi("pythonComment",      s:comment,   s:n,  "italic")
call s:hi("pythonTodo",         s:bg,        s:gold,  "bold")
call s:hi("pythonError",        s:error,     s:n)
call s:hi("pythonIndentError",  s:error,     s:n)
call s:hi("pythonSpaceError",   s:n,         s:diff_delete)

" ---------------------------------------------------------------------------
"  BASH / SHELL
" ---------------------------------------------------------------------------
call s:hi("shStatement",      s:pink,      s:n)
call s:hi("shConditional",    s:pink,      s:n)
call s:hi("shLoop",           s:pink,      s:n)
call s:hi("shFor",            s:pink,      s:n)
call s:hi("shRepeat",         s:pink,      s:n)
call s:hi("shCaseBar",        s:pink,      s:n)
call s:hi("shCaseIn",         s:pink,      s:n)
call s:hi("shCaseCommandSub", s:pink,      s:n)
call s:hi("shCaseExSingleQuote", s:straw,  s:n)
call s:hi("shCaseRange",      s:pink,      s:n)
call s:hi("shKeyword",        s:pink,      s:n)
call s:hi("shIf",             s:pink,      s:n)
call s:hi("shDo",             s:pink,      s:n)

call s:hi("shVariable",       s:orange,    s:n)
call s:hi("shDeref",          s:orange,    s:n)
call s:hi("shDerefSimple",    s:orange,    s:n)
call s:hi("shDerefSpecial",   s:coral,     s:n)
call s:hi("shDerefVar",       s:orange,    s:n)
call s:hi("shSetList",        s:orange,    s:n)
call s:hi("shSet",            s:pink,      s:n)

call s:hi("shFunction",       s:green,     s:n)
call s:hi("shFunctionKey",    s:pink,      s:n,  "bold")
call s:hi("shFunctionOne",    s:green,     s:n)
call s:hi("shFunctionTwo",    s:green,     s:n)
call s:hi("shCommandSub",     s:gold,      s:n)
call s:hi("shCmdSubRegion",   s:fg,        s:n)

call s:hi("shCmd",            s:gold,      s:n)
call s:hi("shCmdParenRegion", s:gold,      s:n)
call s:hi("shExpr",           s:gold,      s:n)
call s:hi("shBuiltinCmd",     s:orchid,    s:n)

call s:hi("shComment",        s:comment,   s:n,  "italic")
call s:hi("shSheBang",        s:comment,   s:n,  "bold,italic")
call s:hi("shTodo",           s:bg,        s:gold,  "bold")

call s:hi("shSingleQuote",    s:straw,     s:n)
call s:hi("shDoubleQuote",    s:straw,     s:n)
call s:hi("shQuote",          s:straw,     s:n)
call s:hi("shString",         s:straw,     s:n)
call s:hi("shEcho",           s:straw,     s:n)
call s:hi("shEscape",         s:aqua,      s:n)

call s:hi("shOperator",       s:pink,      s:n)
call s:hi("shArithmetic",     s:purple,    s:n)
call s:hi("shNumber",         s:purple,    s:n)
call s:hi("shTestOpr",        s:pink,      s:n)
call s:hi("shOption",         s:aqua,      s:n)
call s:hi("shParen",          s:fg,        s:n)
call s:hi("shRedir",          s:coral,     s:n)
call s:hi("shHereDoc",        s:straw,     s:n,  "italic")
call s:hi("shHereString",     s:straw,     s:n)
call s:hi("shGlob",           s:aqua,      s:n)
call s:hi("shPattern",        s:aqua,      s:n)

" ---------------------------------------------------------------------------
"  ADDITIONAL LANGUAGE SUPPORT
" ---------------------------------------------------------------------------
" --- Lua ---
call s:hi("luaStatement",     s:pink,      s:n)
call s:hi("luaRepeat",        s:pink,      s:n)
call s:hi("luaCond",          s:pink,      s:n)
call s:hi("luaFunction",      s:pink,      s:n,  "bold")
call s:hi("luaString",        s:straw,     s:n)
call s:hi("luaNumber",        s:purple,    s:n)
call s:hi("luaConstant",      s:pink,      s:n)
call s:hi("luaBuiltin",       s:orchid,    s:n)
call s:hi("luaComment",       s:comment,   s:n,  "italic")
call s:hi("luaTable",         s:delimiter, s:n)

" --- Makefile ---
call s:hi("makeIdent",        s:orange,    s:n)
call s:hi("makeCommands",     s:fg,        s:n)
call s:hi("makeTarget",       s:green,     s:n)
call s:hi("makeSpecTarget",   s:aqua,      s:n)
call s:hi("makeComment",      s:comment,   s:n,  "italic")

" --- CMake ---
call s:hi("cmakeCommand",          s:green,  s:n)
call s:hi("cmakeKWproject",        s:pink,   s:n)
call s:hi("cmakeKWadd_executable", s:aqua,   s:n)
call s:hi("cmakeKWadd_library",    s:aqua,   s:n)
call s:hi("cmakeArguments",        s:fg,     s:n)
call s:hi("cmakeVariable",         s:orange, s:n)
call s:hi("cmakeString",           s:straw,  s:n)
call s:hi("cmakeComment",          s:comment,s:n,  "italic")

" --- Markdown ---
call s:hi("markdownH1",            s:gold,      s:n,  "bold")
call s:hi("markdownH2",            s:orange,    s:n,  "bold")
call s:hi("markdownH3",            s:pink,      s:n,  "bold")
call s:hi("markdownH4",            s:blue,      s:n,  "bold")
call s:hi("markdownH5",            s:purple,    s:n,  "bold")
call s:hi("markdownH6",            s:fg_alt,    s:n,  "bold")
call s:hi("markdownHeadingDelimiter", s:fg_dim, s:n)
call s:hi("markdownCode",          s:straw,     s:n)
call s:hi("markdownCodeBlock",     s:straw,     s:n)
call s:hi("markdownCodeDelimiter", s:fg_dim,    s:n)
call s:hi("markdownBold",          s:fg,        s:n,  "bold")
call s:hi("markdownItalic",        s:fg,        s:n,  "italic")
call s:hi("markdownUrl",           s:blue,      s:n,  "underline")
call s:hi("markdownLinkText",      s:aqua,      s:n)
call s:hi("markdownListMarker",    s:coral,     s:n)
call s:hi("markdownBlockquote",    s:comment,   s:n,  "italic")

" --- JSON / YAML / TOML ---
call s:hi("jsonKeyword",       s:blue,      s:n)
call s:hi("jsonString",        s:straw,     s:n)
call s:hi("jsonNumber",        s:purple,    s:n)
call s:hi("jsonBoolean",       s:pink,      s:n)
call s:hi("jsonNull",          s:pink,      s:n)
call s:hi("jsonBraces",        s:fg_alt,    s:n)
call s:hi("yamlKey",           s:blue,      s:n)
call s:hi("yamlBlockMappingKey", s:blue,    s:n)
call s:hi("yamlAnchor",        s:orange,    s:n)
call s:hi("yamlAlias",         s:orange,    s:n)
call s:hi("tomlTable",         s:blue,      s:n,  "bold")
call s:hi("tomlKey",           s:blue,      s:n)
call s:hi("tomlString",        s:straw,     s:n)
call s:hi("tomlInteger",       s:purple,    s:n)
call s:hi("tomlFloat",         s:purple,    s:n)
call s:hi("tomlBoolean",       s:pink,      s:n)
call s:hi("tomlDate",          s:purple,    s:n)

" --- Git ---
call s:hi("gitcommitSummary",  s:fg,        s:n)
call s:hi("gitcommitComment",  s:comment,   s:n,  "italic")
call s:hi("gitcommitBranch",   s:gold,      s:n,  "bold")
call s:hi("gitcommitDiff",     s:fg_dim,    s:n)

" --- Vim script ---
call s:hi("vimCommand",       s:pink,      s:n)
call s:hi("vimLet",           s:pink,      s:n)
call s:hi("vimVar",           s:sand,      s:n)
call s:hi("vimFuncName",      s:orchid,    s:n)
call s:hi("vimUserFunc",      s:green,     s:n)
call s:hi("vimFunction",      s:green,     s:n)
call s:hi("vimString",        s:straw,     s:n)
call s:hi("vimNumber",        s:purple,    s:n)
call s:hi("vimComment",       s:comment,   s:n,  "italic")
call s:hi("vimLineComment",   s:comment,   s:n,  "italic")
call s:hi("vimOption",        s:blue,      s:n)
call s:hi("vimAutoEvent",     s:aqua,      s:n)

" =============================================================================
"  4. REGEX HEURISTICS (plain Vim has no parser, so these fill the gaps)
"     Hooked on the Syntax event so they survive `:set syntax=...`.
"     Order matters: at the same start column the LAST defined match wins,
"     and keywords (if, return, sizeof, print ...) always beat matches.
" =============================================================================
function! s:CactusC() abort
    if get(g:, 'colors_name', '') !=# 'cactus-glow' | return | endif
    " ALL_CAPS constants / macro names (NULL, MAX_N, EOF) -> purple
    syntax match cAllCaps /\<\u[A-Z0-9_]\+\>/
    " PascalCase -> user type / class (needs a lowercase letter, so
    " ALL_CAPS is excluded)
    syntax match cUserType /\<\u\w*\l\w*\>/
    " Any word followed by ( -> call (green)
    syntax match cCustomFunc /\<\h\w*\ze\s*(/
    " Arithmetic operators + - * (not "/", which would break // and /*;
    " not the - of ->)
    syntax match cArithOp /[+*]\|-\%(>\)\@!/ contained
                \ containedin=ALLBUT,cComment,cCommentL,cCommentStart,cCommentString,cComment2String,cCppComment,cCppComment2,cString,cCppString,cCharacter,cIncluded,cPreProc,cDefine,cInclude
    " Member access: obj.field / ptr->field -> orange
    syntax match cMember /\%(\.\|->\)\@2<=\h\w*/
    " Method calls: obj.method( / ptr->method(
    syntax match cMethodCall /\.\@1<=\h\w*\ze\s*(/
    syntax match cArrowMethod /\%(->\)\@2<=\h\w*\ze\s*(/
    " Function DEFINITION: a name followed by ( on a line that starts at
    " column 0 with a return type, and doesn't end in ; (so prototypes and
    " calls are skipped). Handles  static const char *name(  and
    " std::vector<int> Foo::bar(  .  Defined last so it beats the call match.
    syntax match cFuncDef /\%(^\h[[:alnum:]_:<>, ]*[[:space:]*&:]\)\@200<=\h\w*\ze\s*([^;]*$/
    if &syntax ==# 'cpp'
        " Namespace before :: (std::, boost::) -> blue
        syntax match cppNamespace /\<\h\w*\ze::/
        syntax match cppScopeRes /::/
        syntax keyword cppStdObject cout cin cerr clog endl flush
                    \ setw setfill setprecision boolalpha noboolalpha hex dec oct
                    \ left right fixed scientific showpoint noshowpoint
                    \ ws noskipws skipws uppercase nouppercase
                    \ unitbuf nounitbuf showbase noshowbase showpos noshowpos
                    \ internal setbase
        syntax keyword cppStdType string vector map set list array
                    \ unordered_map unordered_set pair tuple optional variant any
                    \ shared_ptr unique_ptr weak_ptr make_shared make_unique
                    \ function bind thread mutex atomic future promise
                    \ ifstream ofstream fstream stringstream istringstream ostringstream
                    \ regex smatch size_t
    endif
endfunction

function! s:CactusFortran() abort
    if get(g:, 'colors_name', '') !=# 'cactus-glow' | return | endif
    " `use` is an import, like #include / import -> aqua
    syntax keyword fortranUse use
    " `implicit none` is a statement, not a type -> pink
    syntax match fortranImplicitNone /^\s*\zsimplicit\s\+none\>/
    " Derived-type components: obj%field, obj%method(...)
    syntax match fortranMember /%\@1<=\a\w*/
    " module / program / submodule names -> blue (subroutine & function
    " names stay green via fortranUnitName). Defined after, so it wins.
    syntax match fortranModuleName /\%(\<\%(end\s*\)\=\%(module\|program\|submodule\)\s\+\)\@20<=\a\w*/
    syntax match fortranModuleName /\%(\<use\s*\%(,\s*\%(non_\)\=intrinsic\s*::\)\=\s*\)\@40<=\a\w*/
endfunction

function! s:CactusPython() abort
    if get(g:, 'colors_name', '') !=# 'cactus-glow' | return | endif
    " ALL_CAPS module constants -> purple
    syntax match pythonAllCaps /\<\u[A-Z0-9_]\+\>/
    " PascalCase -> class
    syntax match pythonUserType /\<\u\w*\l\w*\>/
    " Plain calls foo(...) -> green
    syntax match pythonFuncCall /\<\h\w*\ze\s*(/
    " Attribute access obj.attr -> orange; method call obj.meth( -> orange
    " (they sit inside the base syntax's transparent pythonAttribute item)
    syntax match pythonMember /\.\@1<=\h\w*/
    syntax match pythonMethodCall /\.\@1<=\h\w*\ze\s*(/
    " self / cls, and booleans/None back to pink (base syntax files them
    " under pythonBuiltin)
    syntax keyword pythonSelf self cls
    syntax keyword pythonBoolean True False
    syntax keyword pythonNone None
    " Built-in types used as hints / constructors -> blue italic
    syntax keyword pythonBuiltinType int float complex str bytes bytearray
                \ bool list dict set frozenset tuple object type
    " def / class: bold block openers; class names blue, def names green
    syntax keyword pythonDefKeyword def nextgroup=pythonFunction skipwhite
    syntax keyword pythonDefKeyword class nextgroup=pythonClassName skipwhite
    syntax match pythonClassName /\%(\<class\s\+\)\@20<=\h\w*/ contained
endfunction

augroup CactusGlowSyntax
    autocmd!
    autocmd Syntax c,cpp   call s:CactusC()
    autocmd Syntax fortran call s:CactusFortran()
    autocmd Syntax python  call s:CactusPython()
augroup END

" Apply to the current buffer too when the scheme is loaded after it opened
if &syntax =~# '^\%(c\|cpp\)$'
    call s:CactusC()
elseif &syntax ==# 'fortran'
    call s:CactusFortran()
elseif &syntax ==# 'python'
    call s:CactusPython()
endif

" =============================================================================
"  5. TREESITTER / LSP GROUPS (Neovim — kept in sync with the palette)
" =============================================================================
if has('nvim')
    hi! link @comment          Comment
    hi! link @error            Error
    hi! link @none             Normal
    hi! link @preproc          PreProc
    hi! link @define           Define
    call s:hi("@punctuation.bracket",   s:fg_alt,    s:n)
    call s:hi("@punctuation.delimiter", s:delimiter, s:n)
    call s:hi("@punctuation.special",   s:aqua,      s:n)
    hi! link @string           String
    hi! link @string.regex     SpecialChar
    hi! link @string.escape    SpecialChar
    hi! link @string.special   SpecialChar
    hi! link @character        Character
    hi! link @number           Number
    hi! link @float            Float
    hi! link @boolean          Boolean
    hi! link @function         CactusFuncDef
    hi! link @function.call    CactusFuncCall
    hi! link @function.builtin CactusBuiltin
    call s:hi("@function.macro",        s:aqua,      s:n)
    hi! link @method           CactusFuncDef
    hi! link @method.call      CactusMethod
    hi! link @function.method.call CactusMethod
    hi! link @constructor      CactusUserType
    hi! link @keyword          Keyword
    hi! link @keyword.function Structure
    hi! link @keyword.operator Operator
    hi! link @keyword.return   Keyword
    hi! link @keyword.import   Include
    hi! link @conditional      Conditional
    hi! link @repeat           Repeat
    hi! link @label            Label
    hi! link @exception        Exception
    hi! link @operator         Operator
    hi! link @type             CactusUserType
    hi! link @type.builtin     Type
    hi! link @type.definition  CactusUserType
    hi! link @type.qualifier   StorageClass
    hi! link @storageclass     StorageClass
    hi! link @structure        Structure
    hi! link @variable         Identifier
    hi! link @variable.builtin CactusSelf
    hi! link @variable.parameter CactusParam
    hi! link @parameter        CactusParam
    hi! link @variable.member  CactusMember
    hi! link @property         CactusMember
    hi! link @field            CactusMember
    hi! link @constant         Constant
    call s:hi("@constant.builtin",      s:pink,      s:n)
    hi! link @constant.macro   Constant
    hi! link @include          Include
    hi! link @namespace        CactusNamespace
    hi! link @module           CactusNamespace
    hi! link @attribute        PreProc
    call s:hi("@tag",                   s:pink,      s:n)
    call s:hi("@tag.attribute",         s:orange,    s:n)
    call s:hi("@tag.delimiter",         s:fg_dim,    s:n)
    hi! link @lsp.type.type          CactusUserType
    hi! link @lsp.type.class         CactusUserType
    hi! link @lsp.type.struct        CactusUserType
    hi! link @lsp.type.enum          CactusUserType
    hi! link @lsp.type.interface     CactusUserType
    hi! link @lsp.type.typeParameter CactusUserType
    hi! link @lsp.type.parameter     CactusParam
    hi! link @lsp.type.variable      Identifier
    hi! link @lsp.type.property      CactusMember
    hi! link @lsp.type.function      CactusFuncDef
    hi! link @lsp.type.method        CactusMethod
    hi! link @lsp.type.macro         Macro
    hi! link @lsp.type.decorator     PreProc
    hi! link @lsp.type.namespace     CactusNamespace
    hi! link @lsp.type.enumMember    Constant
    call s:hi("@lsp.mod.deprecated",    s:fg_dim,    s:n,  "strikethrough")
endif

" =============================================================================
"  6. PLUGIN SUPPORT
" =============================================================================
" --- GitGutter / GitSigns ---
call s:hi("GitGutterAdd",         s:green,   s:n)
call s:hi("GitGutterChange",      s:gold,    s:n)
call s:hi("GitGutterDelete",      s:coral,   s:n)
call s:hi("GitSignsAdd",          s:green,   s:n)
call s:hi("GitSignsChange",       s:gold,    s:n)
call s:hi("GitSignsDelete",       s:coral,   s:n)

" --- nvim-cmp ---
call s:hi("CmpItemAbbr",          s:fg_alt,  s:n)
call s:hi("CmpItemAbbrMatch",     s:gold,    s:n,  "bold")
call s:hi("CmpItemAbbrMatchFuzzy",s:gold,    s:n)
call s:hi("CmpItemKindFunction",  s:green,   s:n)
call s:hi("CmpItemKindMethod",    s:orange,  s:n)
call s:hi("CmpItemKindVariable",  s:sand,    s:n)
call s:hi("CmpItemKindKeyword",   s:pink,    s:n)
call s:hi("CmpItemKindText",      s:fg_dim,  s:n)
call s:hi("CmpItemKindProperty",  s:orange,  s:n)
call s:hi("CmpItemKindUnit",      s:purple,  s:n)
call s:hi("CmpItemKindClass",     s:blue,    s:n)

" --- Telescope ---
call s:hi("TelescopeBorder",       s:bg_hl,   s:n)
call s:hi("TelescopePromptBorder", s:gold,    s:n)
call s:hi("TelescopeMatching",     s:gold,    s:n,  "bold")
call s:hi("TelescopeSelection",    s:fg,      s:bg_visual)

" --- NERDTree ---
call s:hi("NERDTreeDir",          s:blue,     s:n,  "bold")
call s:hi("NERDTreeDirSlash",     s:blue,     s:n)
call s:hi("NERDTreeFile",         s:fg_alt,   s:n)
call s:hi("NERDTreeExecFile",     s:gold,     s:n)
call s:hi("NERDTreeOpenable",     s:gold,     s:n)
call s:hi("NERDTreeClosable",     s:coral,    s:n)

" --- ALE ---
call s:hi("ALEError",             s:error,    s:n,  "undercurl")
call s:hi("ALEWarning",           s:warn,     s:n,  "undercurl")
call s:hi("ALEInfo",              s:info,     s:n,  "undercurl")
call s:hi("ALEErrorSign",         s:error,    s:bg)
call s:hi("ALEWarningSign",       s:warn,     s:bg)

" --- Diagnostics (Neovim / LSP clients) ---
call s:hi("DiagnosticError",      s:error,    s:n)
call s:hi("DiagnosticWarn",       s:warn,     s:n)
call s:hi("DiagnosticInfo",       s:info,     s:n)
call s:hi("DiagnosticHint",       s:aqua,     s:n)
call s:hi("DiagnosticUnderlineError", s:n,    s:n,  "undercurl")
call s:hi("DiagnosticUnderlineWarn",  s:n,    s:n,  "undercurl")
call s:hi("DiagnosticUnderlineInfo",  s:n,    s:n,  "undercurl")
call s:hi("DiagnosticUnderlineHint",  s:n,    s:n,  "undercurl")

" --- Indent guides ---
call s:hi("IndentBlanklineChar",        s:bg_hl,   s:n)
call s:hi("IndentBlanklineContextChar", s:fg_dim,  s:n)
