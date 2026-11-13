
" -----------------------------------------------------------------------------
"
"                            -----------------------
"                                   - VIMRC -
"                                       ~
"                              CoenAL; 13-Nov-2026
"                            -----------------------
"


" ---- GENERAL SETTINGS -------------------------------------------------------

nnoremap <SPACE> <Nop>
let mapleader = " "

" Undo directory (cross-platform)
if has('nvim')
    let s:undo_dir = stdpath('state') . '/undo'
else
    let s:undo_dir = expand('~/.vim/undodir')
endif

call mkdir(s:undo_dir, 'p')
let &undodir = s:undo_dir
set undofile

" Interface
set number
set relativenumber
set scrolloff=8
set colorcolumn=80
set incsearch
set hlsearch

if has('termguicolors')
    set termguicolors
endif

" Files
set noswapfile
set nobackup
set nowritebackup

" Indentation
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set smartindent
set nowrap

" Splits
set splitright
set splitbelow


" ---- COLORS -----------------------------------------------------------------

colorscheme catppuccin_mocha

highlight ColorColumn cterm=NONE guifg=white guibg=#600000
highlight CursorLine cterm=NONE guifg=white guibg=#003050 gui=bold
highlight IncSearch cterm=NONE guifg=White guibg=#875fd7 gui=bold
highlight Normal cterm=NONE guibg=#001a33
highlight LineNr cterm=NONE guifg=#808080
highlight CursorLineNr cterm=NONE guifg=Grey


" ---- REMAPS -----------------------------------------------------------------

" Save and source file
nnoremap <leader><leader>x <cmd>w<CR><cmd>%so<CR>

" Split navigation
nnoremap <C-h> <C-w><C-h>
nnoremap <C-j> <C-w><C-j>
nnoremap <C-k> <C-w><C-k>
nnoremap <C-l> <C-w><C-l>

" Select open buffer
nnoremap <leader>b :ls<CR>:b<space>

" Search settings
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <silent> <Esc> <Cmd>nohlsearch<CR>

" Move lines around
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" Yank and Put bindings
xnoremap <leader>p "_dP
nnoremap <leader>y "+y
vnoremap <leader>y "+y
nnoremap <leader>Y "+Y

" Find and replace current word
nnoremap <leader>s :%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>


" ----- AUTOCOMMANDS ----------------------------------------------------------

" Highlight yanked text
augroup highlightYankedText
    autocmd!
    autocmd TextYankPost * call FlashYankedText()
augroup END

" Cursor decoration
augroup CursorDecoration
    autocmd!
    autocmd WinEnter,BufWinEnter * setlocal cursorline
    autocmd WinLeave,InsertEnter * setlocal nocursorline
    autocmd InsertLeave * setlocal cursorline
    autocmd InsertLeave * highlight Cursor guibg=Black
augroup END


" ---- FUNCTIONS --------------------------------------------------------------

" Highlight yanked text
function! FlashYankedText()
    if !exists('g:yankedTextMatches')
        let g:yankedTextMatches = []
    endif

    let matchId = matchadd('IncSearch', ".\\%>'\\[\\_.*\\%<']..")
    let windowId = win_getid()

    call add(g:yankedTextMatches, [windowId, matchId])
    call timer_start(200, 'DeleteTemporaryMatch')
endfunction

function! DeleteTemporaryMatch(timerId)
    while !empty(g:yankedTextMatches)
        let match = remove(g:yankedTextMatches, 0)
        let windowID = match[0]
        let matchID = match[1]

        if win_id2win(windowID) != 0
            try
                call matchdelete(matchID, windowID)
            catch
            endtry
        endif
    endwhile
endfunction


" ---- NETRW ------------------------------------------------------------------

let g:netrw_liststyle = 3
let g:netrw_winsize = -28
let g:netrw_banner = 0

" Reuse current window when opening files
let g:netrw_browse_split = 0

" Direct file opening to the leftmost window
let g:netrw_chgwin = 1

function! ToggleNetrw()
    for w in getwininfo()
        if getbufvar(winbufnr(w.winid), '&filetype') ==# 'netrw'
            call win_execute(w.winid, 'close')
            return
        endif
    endfor

    Lexplore!
endfunction

function! FocusNetrw()
    for w in getwininfo()
        if getbufvar(winbufnr(w.winid), '&filetype') ==# 'netrw'
            call win_gotoid(w.winid)
            return
        endif
    endfor

    Lexplore!
endfunction

" Toggle sidebar
nnoremap <silent> <leader>- :call ToggleNetrw()<CR>

" Focus sidebar
nnoremap <silent> - :call FocusNetrw()<CR>

" -------------------------------- EOF ----------------------------------------
"
