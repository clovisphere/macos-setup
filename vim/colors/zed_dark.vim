" One Dark inspired palette for classic Vim; no plugin required.
set background=dark
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'zed_dark'
function! s:hi(group, fg, bg, cfg, cbg, attr) abort
  execute 'highlight' a:group 'guifg=' . a:fg 'guibg=' . a:bg 'ctermfg=' . a:cfg 'ctermbg=' . a:cbg 'gui=' . a:attr 'cterm=' . a:attr
endfunction
call s:hi('Normal', '#abb2bf', '#282c34', '145', '235', 'NONE')
call s:hi('Comment', '#7f848e', 'NONE', '102', 'NONE', 'italic')
call s:hi('Constant', '#d19a66', 'NONE', '173', 'NONE', 'NONE')
call s:hi('String', '#98c379', 'NONE', '114', 'NONE', 'NONE')
call s:hi('Character', '#98c379', 'NONE', '114', 'NONE', 'NONE')
call s:hi('Identifier', '#e06c75', 'NONE', '168', 'NONE', 'NONE')
call s:hi('Function', '#61afef', 'NONE', '75', 'NONE', 'NONE')
call s:hi('Statement', '#c678dd', 'NONE', '176', 'NONE', 'NONE')
call s:hi('PreProc', '#56b6c2', 'NONE', '73', 'NONE', 'NONE')
call s:hi('Type', '#e5c07b', 'NONE', '180', 'NONE', 'NONE')
call s:hi('Special', '#56b6c2', 'NONE', '73', 'NONE', 'NONE')
call s:hi('LineNr', '#636d83', '#282c34', '60', '235', 'NONE')
call s:hi('CursorLineNr', '#abb2bf', '#2c313a', '145', '236', 'NONE')
call s:hi('CursorLine', 'NONE', '#2c313a', 'NONE', '236', 'NONE')
call s:hi('SignColumn', '#636d83', '#282c34', '60', '235', 'NONE')
call s:hi('VertSplit', '#181a1f', '#181a1f', '234', '234', 'NONE')
call s:hi('StatusLine', '#abb2bf', '#21252b', '145', '234', 'NONE')
call s:hi('StatusLineNC', '#636d83', '#21252b', '60', '234', 'NONE')
call s:hi('TabLine', '#7f848e', '#21252b', '102', '234', 'NONE')
call s:hi('TabLineSel', '#abb2bf', '#282c34', '145', '235', 'NONE')
call s:hi('TabLineFill', '#21252b', '#21252b', '234', '234', 'NONE')
call s:hi('Visual', 'NONE', '#3e4451', 'NONE', '238', 'NONE')
call s:hi('Search', '#282c34', '#e5c07b', '235', '180', 'NONE')
call s:hi('IncSearch', '#282c34', '#61afef', '235', '75', 'NONE')
call s:hi('Pmenu', '#abb2bf', '#21252b', '145', '234', 'NONE')
call s:hi('PmenuSel', '#282c34', '#61afef', '235', '75', 'NONE')
call s:hi('Directory', '#61afef', 'NONE', '75', 'NONE', 'NONE')
call s:hi('NonText', '#3e4451', 'NONE', '238', 'NONE', 'NONE')
call s:hi('EndOfBuffer', '#282c34', '#282c34', '235', '235', 'NONE')
call s:hi('MatchParen', '#61afef', '#3e4451', '75', '238', 'bold')
call s:hi('ErrorMsg', '#e06c75', 'NONE', '168', 'NONE', 'NONE')
call s:hi('WarningMsg', '#e5c07b', 'NONE', '180', 'NONE', 'NONE')
call s:hi('GitGutterAdd', '#98c379', '#282c34', '114', '235', 'NONE')
call s:hi('GitGutterChange', '#e5c07b', '#282c34', '180', '235', 'NONE')
call s:hi('GitGutterDelete', '#e06c75', '#282c34', '168', '235', 'NONE')
highlight! link NERDTreeDir Directory
highlight! link NERDTreeDirSlash Comment
highlight! link NERDTreeOpenable Comment
highlight! link NERDTreeClosable Comment
highlight! link ALEErrorSign ErrorMsg
highlight! link ALEWarningSign WarningMsg
delfunction s:hi
