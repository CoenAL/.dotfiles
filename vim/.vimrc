" -----------------------------------------------------------------------------

"                            -----------------------
"                                   - VIMRC -      
"                                       ~          
"                              CoenAL; 03-Jul-2024 
"                            -----------------------


nnoremap <SPACE> <Nop>
let mapleader=" "
set undodir=~\.vim\undodir
set undofile
set number relativenumber
set is hls
set termguicolors
set swapfile!
set nobackup nowritebackup
set scrolloff=8
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set smartindent
set wrap!
set splitright
set splitbelow
set colorcolumn=80

" ---- HIGHLIGHTS -------------------------------------------------------------
highlight colorcolumn cterm=NONE guifg=white guibg=#600000
highlight CursorColumn cterm=NONE guibg=#003050
highlight CursorLine cterm=NONE guifg=white guibg=#003050 gui=bold
highlight IncSearch cterm=NONE guifg=White guibg=#875fd7 gui=bold
highlight Normal cterm=NONE guibg=#001a33
highlight LineNr cterm=NONE guifg=#808080
highlight CursorLineNr cterm=NONE guifg=Grey

colorscheme catppuccin_mocha

" ---- REMAPS -----------------------------------------------------------------
" ---- Toggle Vexplore (vertical Netrw)
map <silent> <leader>- :call ToggleVExplorer()<CR>

" ---- Save and source file
nnoremap <leader><leader>x <cmd>w<CR><cmd>%so<CR>

" ---- Split navigation
nnoremap <C-h> <C-w><C-h>
nnoremap <C-j> <C-w><C-j>
nnoremap <C-k> <C-w><C-k>
nnoremap <C-l> <C-w><C-l>

" ---- select open buffer -----------------------------------------------------
nnoremap <leader>b :ls<CR>:b<space>

" ---- Search settings
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <silent> <Esc> <Cmd>nohlsearch<CR>

" ---- Move lines around
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" ---- Yank and Put bindings
xnoremap <leader>p "_dP
nnoremap <leader>y "+y
vnoremap <leader>y "+y
nnoremap <leader>Y "+Y

" ---- Find and replace current word
nnoremap <leader>s :%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>

" ----- AUTOCOMMANDS ----------------------------------------------------------
" ---- Highlight yanked text
augroup highlightYankedText
    autocmd!
    autocmd TextYankPost * call FlashYankedText()
augroup END

" ---- Cursor decoration
augroup CursorDecoration
    autocmd!
    autocmd WinEnter * set cursorcolumn
    autocmd BufWinEnter * set cursorcolumn
    autocmd WinLeave * set cursorcolumn!
    autocmd WinEnter * set cursorline
    autocmd BufWinEnter * set cursorline
    autocmd WinLeave * set cursorline!
    autocmd InsertEnter * highlight Cursorline guibg=#008080
    autocmd InsertEnter * highlight Cursorcolumn guibg=#005050
    autocmd InsertLeave * highlight Cursorline guibg=#003050
    autocmd InsertLeave * highlight Cursorcolumn guibg=#003050
    autocmd InsertLeave * highlight Cursor guibg=Black
    autocmd InsertLeave * highlight Cursor guibg=Black
augroup END

" ---- FUNCTIONS --------------------------------------------------------------
" ---- functions for highlight yanked text autocommand
function! FlashYankedText()
    if (!exists('g:yankedTextMatches'))
        let g:yankedTextMatches = []
    endif

    let matchId = matchadd('IncSearch', ".\\%>'\\[\\_.*\\%<']..")
    let windowId = winnr()

    call add(g:yankedTextMatches, [windowId, matchId])
    call timer_start(200, 'DeleteTemporaryMatch')
endfunction

function! DeleteTemporaryMatch(timerId)
    while !empty(g:yankedTextMatches)
        let match = remove(g:yankedTextMatches, 0)
        let windowID = match[0]
        let matchID = match[1]

        try
            call matchdelete(matchID, windowID)
        endtry
    endwhile
endfunction

" ---- function to toggle vertical netrw as side bar
let g:netrw_liststyle = 3
let g:netrw_winsize = - 28
let g:netrw_altv = 1
function! ToggleVExplorer()
  if exists("t:expl_buf_num")
      let expl_win_num = bufwinnr(t:expl_buf_num)
      if expl_win_num != -1
          let cur_win_id = win_getid()
          exec expl_win_num . 'windo close'
          let prev_win_num = win_id2win(cur_win_id)
          if prev_win_num != 0
              exec prev_win_num . 'wincmd w'
          endif
      endif
      unlet t:expl_buf_num
  else
      exec '1wincmd w'
      Vexplore
      let t:expl_buf_num = bufnr("%")
  endif
endfunction

" -------------------------------- EOF ----------------------------------------

