" Colorscheme name: ps2

highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'ps2'

" ====================================================================================
" PS2 BIOS & System Menu Palette Reference
" ====================================================================================
" Void Black:       #000000 | Boot screen void & tower backdrop
" Abyssal Cobalt:   #030816 | Deep boot gradient & System Config base
" Deep Cobalt:      #07142e | Main menu & System Config shadow panels
" Ultramarine:      #0b1f44 | Sub-menu ambient depth & tower glow
" Browser Gray:     #28303e |
" Active Selection: #123873 | Highlighted menu row background
" Bright Highlight: #245db8 | Active cursor bar & selected setting glow
" Wireframe Grid:   #1a3668 | System Config dividers & container borders
" Inactive Fog:     #5a739c | Unselected options & distant monolith towers
" LCD White (fg):   #e4eeff | Primary menu typography & active labels
" Crystal Ice:      #82e9ff | Specular highlights, arrows & secondary glyphs
" Orb Cyan:         #29c5ff | Floating orbs & active focus accent
" Seafoam Teal:     #4fd1c5 | Ambient orb trail & secondary status tint
" Cross Blue:       #629eff |
" Triangle Green:   #32e88a |
" Circle Red:       #ff5972 |
" Square Magenta:   #d978f5 |
" Memory Card Gold: #f0c05a | Yellow highlights
" ====================================================================================

" ===========================================
" Color Palette Reference (loose)
" ===========================================
" Background: #030816  | Foreground:  #e4eeff
" Comments:   #5a739c  | Functions:   #29c5ff
" Strings:    #4fd1c5  | Types:       #d978f5
" Statements: #32e88a  | Constants:   #629eff
" PreProc:    #ff5972  | Identifiers: #82e9ff
" ===========================================

"------------------------------
" Core UI Elements
"
" highlight Normal / Terminal
let s:bg_colors = ['#000000', '#030816', '#07142e', '#0b1f44', '#0e2652', '#28303e']
let s:fg_colors = ['#e4eeff', '#dce7fc', '#d4e0f7', '#ccd9f2', '#c4d2ed', '#e4eeff']
let s:index     = len(s:bg_colors) - 1

func! s:CycleBackground(prev)
  if a:prev
    let s:index = (s:index - 1 + len(s:bg_colors)) % len(s:bg_colors)
  else
    let s:index = (s:index + 1) % len(s:bg_colors)
  endif
  let l:next_bg_color = s:bg_colors[s:index]
  let l:next_fg_color = s:fg_colors[s:index]
  execute 'hi Normal   guibg=' . l:next_bg_color . ' guifg=' . l:next_fg_color
  execute 'hi Terminal guibg=' . l:next_bg_color . ' guifg=' . l:next_fg_color
endfunc

call s:CycleBackground(0)
command! CycleBGNext call s:CycleBackground(0)
command! CycleBGPrev call s:CycleBackground(1)

hi Cursor  gui=NONE guifg=#030816 guibg=#f0c05a
hi iCursor gui=NONE guifg=#030816 guibg=#ff5972
hi oCursor gui=NONE guifg=#030816 guibg=#32e88a

hi LineNr           guibg=NONE    guifg=#3b527a
hi LineNrAbove      guibg=NONE    guifg=#3b527a
hi LineNrBelow      guibg=NONE    guifg=#3b527a
hi CursorLine       guibg=#0d2854 guifg=NONE    gui=NONE cterm=NONE
hi CursorLineNr     guibg=#0d2854 guifg=#29c5ff gui=NONE cterm=NONE
hi VertSplit        guibg=NONE    guifg=#1a3668 gui=NONE cterm=NONE
hi Visual           guibg=#164182 guifg=NONE
hi Search           guibg=#245db8 guifg=#e4eeff gui=NONE cterm=NONE
hi IncSearch        guibg=#f0c05a guifg=#030816 gui=NONE cterm=NONE
hi MatchParen       guibg=#29c5ff guifg=#030816 gui=underline cterm=underline
hi ColorColumn      guibg=#0a1a38 guifg=NONE

hi Directory        guibg=NONE    guifg=#629eff
hi EndOfBuffer      guibg=NONE    guifg=#263c66
hi NonText          guibg=NONE    guifg=#263c66
hi Folded           guibg=#123873 guifg=#82e9ff
hi FoldColumn       guibg=#123873 guifg=#82e9ff gui=bold cterm=bold
hi SignColumn       guibg=NONE    guifg=#e4eeff gui=bold cterm=bold
hi ModeMsg          guibg=NONE    guifg=#32e88a
hi MsgArea          guibg=NONE    guifg=NONE
hi MsgSeparator     guibg=#0d2854 guifg=#29c5ff gui=bold cterm=bold
hi MoreMsg          guibg=NONE    guifg=#82e9ff

"------------------------------
" Pop-ups and termdebug
"
hi WildMenu         guibg=#e4eeff guifg=#07142e
hi Pmenu            guibg=#07142e guifg=#c4d2ed
hi PmenuSel         guibg=#1c4e9c guifg=#e4eeff

hi Winbar           guibg=NONE    guifg=#f0c05a gui=bold,underline,italic cterm=bold,underline,italic
hi WinbarNC         guibg=NONE    guifg=#8aa2cc gui=NONE,underline,italic cterm=NONE,underline,italic

hi NormalFloat      guibg=#091b3d guifg=#e4eeff
hi FloatBorder      guibg=#07142e guifg=#29c5ff
hi FloatTitle       guibg=#07142e guifg=#e4eeff
hi debugPC          guibg=#28303e guifg=NONE    gui=NONE cterm=NONE
hi debugBreakpoint  guibg=#b8253e guifg=#e4eeff gui=bold cterm=bold

"------------------------------
" Standard Syntax (C)
"
hi Comment      guifg=#5a739c
hi Constant     guifg=#629eff            " Numbers (Cross Blue)
hi cBraces      guifg=#629eff            " Curly braces
hi cDelimiter   guifg=#29c5ff            " (, ), ;
hi String       guifg=#4fd1c5            " String literals
hi Character    guifg=#82e9ff            " Char literals
hi Identifier   guifg=#82e9ff            " Variables
hi Function     guifg=#29c5ff            " Function names (Orb Cyan)
hi Statement    guifg=#32e88a gui=NONE   " if, else, for, while (Triangle Green)
hi PreProc      guifg=#ff5972            " #include, #define, #ifdef (Circle Red)
hi Type         guifg=#d978f5 gui=NONE   " int, void, struct, size_t (Square Pink)
hi StorageClass guifg=#32e88a            " static, const
hi Operator     guifg=#ff5972            " sizeof, +, -, *
hi Special      guifg=#f0c05a            " \n, \t inside strings

"------------------------------
" C/C++ Specific Overrides
"
hi cTypedef       guifg=#d978f5
hi cppAccess      guifg=#32e88a
hi cppCast        guifg=#82e9ff
hi cppExceptions  guifg=#ff5972
hi cppModifier    guifg=#32e88a
hi cppOperator    guifg=#ff5972
hi cppStatement   guifg=#32e88a
hi cppStructure   guifg=#d978f5

"------------------------------
" QuickFix / Diagnostic
"
hi ErrorMsg       guibg=NONE guifg=#ff5972 gui=bold cterm=bold
hi WarningMsg     guibg=NONE guifg=#f0c05a gui=bold cterm=bold
hi OkMsg          guibg=NONE guifg=#32e88a gui=bold cterm=bold
hi StderrMsg      guibg=NONE guifg=#ff5972 gui=bold cterm=bold
hi StdoutMsg      guibg=NONE guifg=NONE
hi QuickFixLine   guibg=#123873 guifg=NONE
hi qfFileName     guifg=#29c5ff

hi Todo           guibg=NONE guifg=#ff5972 gui=bold,underline cterm=bold,underline

"------------------------------
" Diff
"
hi DiffAdd        guibg=#0d4736 guifg=#e4eeff
hi DiffChange     guibg=#143366 guifg=#c4d2ed
hi DiffDelete     guibg=#591928 guifg=#ff8fa0 gui=bold cterm=bold
hi DiffText       guibg=#28303e guifg=#d978f5
hi DiffTextAdd    guibg=#13634b guifg=#ffffff

"------------------------------
" Netrw
"
hi netrwDir       guifg=#29c5ff gui=bold cterm=bold " Directories
hi netrwClassify  guifg=#ff5972                     " Trailing symbols like / or *
hi netrwExe       guifg=#32e88a                     " Executable files
hi netrwSymLink   guifg=#82e9ff                     " Symlinks
hi netrwTreeBar   guifg=#3b527a                     " Tree formatting characters (|)
hi netrwPlain     guifg=#e4eeff                     " Regular files (Foreground)

"------------------------------
" Statusline & Tabline
"
hi StatusLine       guibg=#123873 guifg=#29c5ff gui=bold cterm=bold
hi StatusLineNC     guibg=#091836 guifg=#6f89b5 gui=NONE cterm=NONE
hi StatusLineTerm   guibg=#0f4d3c guifg=#32e88a gui=bold cterm=bold
hi StatusLineTermNC guibg=#0a3329 guifg=#6f89b5 gui=NONE cterm=NONE

hi TabLine      guibg=#0d2854 guifg=#629eff gui=NONE   cterm=NONE " Inactive tabs
hi TabLineSel   guibg=#1c4e9c guifg=#29c5ff gui=bold   cterm=bold " The currently active tab
hi TabLineFill  guibg=#050e21 guifg=#5a739c gui=NONE   cterm=NONE " The empty space behind tabs
hi TabLineInfo  guibg=#050e21 guifg=#5a739c gui=italic cterm=italic
" TabLineInfo needed to apply style without affecting the other tab highlights

"------------------------------
" Terminal Colors (ANSI Palette)
"
" Neovim
let g:terminal_color_0  = '#030816' " Black
let g:terminal_color_1  = '#ff5972' " Red
let g:terminal_color_2  = '#32e88a' " Green
let g:terminal_color_3  = '#f0c05a' " Yellow
let g:terminal_color_4  = '#29c5ff' " Blue
let g:terminal_color_5  = '#d978f5' " Magenta
let g:terminal_color_6  = '#4fd1c5' " Cyan
let g:terminal_color_7  = '#c4d2ed' " White

let g:terminal_color_8  = '#1a3668' " Bright Black
let g:terminal_color_9  = '#ff7a8e' " Bright Red
let g:terminal_color_10 = '#66f2aa' " Bright Green
let g:terminal_color_11 = '#ffd67a' " Bright Yellow
let g:terminal_color_12 = '#629eff' " Bright Blue
let g:terminal_color_13 = '#e69cff' " Bright Magenta
let g:terminal_color_14 = '#82e9ff' " Bright Cyan
let g:terminal_color_15 = '#e4eeff' " Bright White

" Vim
if !has('nvim')
  let g:terminal_ansi_colors = [
    \ '#030816', '#ff5972', '#32e88a', '#f0c05a',
    \ '#29c5ff', '#d978f5', '#4fd1c5', '#c4d2ed',
    \ '#1a3668', '#ff7a8e', '#66f2aa', '#ffd67a',
    \ '#629eff', '#e69cff', '#82e9ff', '#e4eeff'
    \ ]
  if has('gui')
    hi TitleBar guibg=#030816
  endif
endif
