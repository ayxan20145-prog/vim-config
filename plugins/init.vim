let g:plugin_dir = expand('~/.vim/plugged')

function! g:Ensure(repo)
  let name = split(a:repo, '/')[-1]
  let path = g:plugin_dir . '/' . name

  if !isdirectory(path)
    if !isdirectory(g:plugin_dir)
      call mkdir(g:plugin_dir, 'p')
    endif
    execute '!git clone --depth=1 https://github.com/' . a:repo . ' ' . shellescape(path)
  endif

  execute 'set runtimepath+=' . fnameescape(path)
endfunction

source ~/.vim/plugins/ayu.vim
source ~/.vim/plugins/fzf.vim
source ~/.vim/plugins/lsp.vim
source ~/.vim/plugins/autopairs.vim
source ~/.vim/plugins/gitsigns.vim
