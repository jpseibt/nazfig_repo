" Colorscheme name: naz

highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'naz'

" ===========================================
" Color Palette Reference (loose)
" ===========================================
" Background: #101622  | Foreground:  #c3ccdc
" Comments:   #7c8f8f  | Functions:   #0094ea
" Strings:    #37b166  | Types:       #c77212
" Statements: #db9e60  | Constants:   #90ee90
" PreProc:    #ff5874  | Identifiers: #7fdbca
" ===========================================

"------------------------------
" Core UI Elements
"
" highlight Normal / Terminal
let s:bg_colors = ['#101622', '#000d1a', '#00080f', '#171d2a']
let s:fg_colors = ['#c3ccdc', '#cfcfcf', '#cccbbb', '#cccccc']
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

hi Cursor  gui=NONE guifg=Red     guibg=#00ff00
hi iCursor gui=NONE guifg=Black   guibg=#ff0000
hi oCursor gui=NONE guifg=Black   guibg=#00ffff

hi LineNr           guibg=NONE    guifg=#4b6479
hi LineNrAbove      guibg=NONE    guifg=#4b6479
hi LineNrBelow      guibg=NONE    guifg=#4b6479
hi CursorLine       guibg=#11324d guifg=NONE    gui=NONE cterm=NONE
hi CursorLineNr     guibg=#11324d guifg=#0094ea gui=NONE cterm=NONE
hi VertSplit        guibg=NONE    guifg=#252c3f gui=NONE cterm=NONE
hi Visual           guibg=#1d3b53 guifg=NONE
hi Search           guibg=#38507a guifg=#d6deeb gui=NONE cterm=NONE
hi IncSearch        guibg=#ffcb8b guifg=#171a22 gui=NONE cterm=NONE
hi MatchParen       guibg=#002700 guifg=#00ff00 gui=underline cterm=underline
hi ColorColumn      guibg=#2c3043 guifg=NONE

hi Directory        guibg=NONE    guifg=#8888ff
hi EndOfBuffer      guibg=NONE    guifg=#444466
hi NonText          guibg=NONE    guifg=#444466
hi Folded           guibg=#336666 guifg=#000000
hi FoldColumn       guibg=#336666 guifg=#000000 gui=bold cterm=bold
hi SignColumn       guibg=NONE    guifg=#ffffff gui=bold cterm=bold
hi ModeMsg          guibg=NONE    guifg=#90ee90
hi MsgArea          guibg=NONE    guifg=NONE
hi MsgSeparator     guibg=#11324d guifg=#0094ea gui=bold cterm=bold
hi MoreMsg          guibg=NONE    guifg=#40ffbb

"------------------------------
" Pop-ups and termdebug
"
hi WildMenu         guibg=#dddddd guifg=#0094ea
hi Pmenu            guibg=#09243a guifg=#c3ccdc
hi PmenuSel         guibg=#316394 guifg=#d6deeb

hi Winbar           guibg=NONE    guifg=#ffc64b gui=bold,underline,italic cterm=bold,underline,italic
hi WinbarNC         guibg=NONE    guifg=#ffc64b gui=NONE,underline,italic cterm=NONE,underline,italic

hi NormalFloat      guibg=#19344a guifg=#d6deeb
hi FloatBorder      guibg=#09243a guifg=#c3ccdc
hi FloatTitle       guibg=#09243a guifg=#ffffff
hi debugPC          guibg=#000255 guifg=NONE    gui=NONE cterm=NONE
hi debugBreakpoint  guibg=#bb0000 guifg=#dddddd gui=bold cterm=bold

"------------------------------
" Standard Syntax (C)
"
hi Comment      guifg=#7c8f8f
hi Constant     guifg=#90ee90            " Numbers
hi cBraces      guifg=#629eff            " Curly braces
hi cDelimiter   guifg=#0094ea            " (, ), ;
hi String       guifg=#37b166            " String literals
hi Character    guifg=#ae81ff            " Char literals
hi Identifier   guifg=#7fdbca            " Variables
hi Function     guifg=#0094ea            " Function names
hi Statement    guifg=#db9e60 gui=NONE   " if, else, for, while
hi PreProc      guifg=#ff5874            " #include, #define, #ifdef
hi Type         guifg=#c77212 gui=NONE   " int, void, struct, size_t
hi StorageClass guifg=#db9e60            " static, const
hi Operator     guifg=#ff5874            " sizeof, +, -, *
hi Special      guifg=#ff5874            " \n, \t inside strings

"------------------------------
" C/C++ Specific Overrides
"
hi cTypedef       guifg=#db9e60
hi cppAccess      guifg=#db9e60
hi cppCast        guifg=#7fdbca
hi cppExceptions  guifg=#a1cd5e
hi cppModifier    guifg=#db9e60
hi cppOperator    guifg=#a1cd5e
hi cppStatement   guifg=#7fdbca
hi cppStructure   guifg=#db9e60

"------------------------------
" QuickFix / Diagnostic
"
hi ErrorMsg       guibg=NONE guifg=#ff514e gui=bold cterm=bold
hi WarningMsg     guibg=NONE guifg=#ffc64b gui=bold cterm=bold
hi OkMsg          guibg=NONE guifg=#90ee90 gui=bold cterm=bold
hi StderrMsg      guibg=NONE guifg=#ff514e gui=bold cterm=bold
hi StdoutMsg      guibg=NONE guifg=NONE
hi QuickFixLine   guibg=#11324d guifg=NONE
hi qfFileName     guifg=#c77212

hi Todo           guibg=NONE guifg=#dd0000 gui=bold,underline cterm=bold,underline

"------------------------------
" Diff
"
hi DiffAdd        guibg=#009966 guifg=#000000
hi DiffChange     guibg=#88a899 guifg=#222222
hi DiffDelete     guibg=#884444 guifg=#dd6666 gui=bold cterm=bold
hi DiffText       guibg=#006666 guifg=#ffffff
hi DiffTextAdd    guibg=#007766 guifg=#000000

"------------------------------
" Netrw
"
hi netrwDir       guifg=#0094ea gui=bold cterm=bold " Directories
hi netrwClassify  guifg=#ff5874                     " Trailing symbols like / or *
hi netrwExe       guifg=#90ee90                     " Executable files
hi netrwSymLink   guifg=#7fdbca                     " Symlinks
hi netrwTreeBar   guifg=#4b6479                     " Tree formatting characters (|)
hi netrwPlain     guifg=#c3ccdc                     " Regular files (Foreground)

"------------------------------
" Statusline & Tabline
"
hi StatusLine       guibg=#11324d guifg=#0094ea gui=bold cterm=bold
hi StatusLineNC     guibg=#252c3f guifg=#a1aab8 gui=NONE cterm=NONE
hi StatusLineTerm   guibg=#588c58 guifg=#90ee90 gui=bold cterm=bold
hi StatusLineTermNC guibg=#366656 guifg=#a1aab8 gui=NONE cterm=NONE

hi TabLine      guibg=#11324d guifg=#0094ea gui=NONE   cterm=NONE " Inactive tabs
hi TabLineSel   guibg=#366656 guifg=#90ee90 gui=bold   cterm=bold " The currently active tab
hi TabLineFill  guibg=#252c3f guifg=#8c9f9f gui=NONE   cterm=NONE " The empty space behind tabs
hi TabLineInfo  guibg=#252c3f guifg=#8c9f9f gui=italic cterm=italic
" TabLineInfo needed to apply style without affecting the other tab highlights

"------------------------------
" Terminal Colors (ANSI Palette)
"
" Neovim
let g:terminal_color_0  = '#000000' " Black
let g:terminal_color_1  = '#e06c75' " Red
let g:terminal_color_2  = '#98c379' " Green
let g:terminal_color_3  = '#c77212' " Yellow
let g:terminal_color_4  = '#0094ea' " Blue
let g:terminal_color_5  = '#c678dd' " Magenta
let g:terminal_color_6  = '#56b6c2' " Cyan
let g:terminal_color_7  = '#c3ccdc' " White

let g:terminal_color_8  = '#222222' " Bright Black
let g:terminal_color_9  = '#ff5874' " Bright Red
let g:terminal_color_10 = '#90ee90' " Bright Green
let g:terminal_color_11 = '#ffcb8b' " Bright Yellow
let g:terminal_color_12 = '#51afef' " Bright Blue
let g:terminal_color_13 = '#d670d6' " Bright Magenta
let g:terminal_color_14 = '#46ddff' " Bright Cyan
let g:terminal_color_15 = '#eeeeee' " Bright White

" Vim
if !has('nvim')
  let g:terminal_ansi_colors = [
    \ '#000000', '#e06c75', '#98c379', '#c77212',
    \ '#0094ea', '#c678dd', '#56b6c2', '#c3ccdc',
    \ '#222222', '#ff5874', '#90ee90', '#ffcb8b',
    \ '#51afef', '#d670d6', '#46ddff', '#eeeeee'
    \ ]
  if has('gui')
    hi TitleBar guibg=#000000
  endif
endif
