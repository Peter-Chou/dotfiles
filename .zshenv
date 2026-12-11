# snap
export PATH=/snap/bin:$PATH

# python, pipenv
# export PATH=$PATH:$HOME/miniconda3/bin
# export PATH="$PATH:$HOME/.local/bin"
export WORKON_HOME="$HOME/miniconda3/envs"
export PATH=/opt/uv:$PATH
export UV_DEFAULT_INDEX="https://pypi.tuna.tsinghua.edu.cn/simple"

# cmake
export PATH=$HOME/cmake/bin:$PATH

# llvm & clang & clangd
export LLVM_HOME="/opt/llvm"
export PATH=$LLVM_HOME/bin:$PATH

# node
export PATH=$HOME/node/bin:$PATH

# bun
export PATH=$HOME/.bun/bin:$PATH

# maven
export M2_HOME=/opt/maven
export PATH=$M2_HOME/bin:$PATH

# JAVA
export JAVA_HOME="/opt/jdk11"
export PATH=$JAVA_HOME/bin:$PATH

# protoc
export PATH=/opt/protoc/bin:$PATH

# ### emacs
# for tree-sitter.so
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/local/lib
export PATH=$HOME/emacs-30.2/src:$PATH

# WSLg: the Wayland clipboard bridge cannot sync with Windows; use XWayland.
emacs() {
  if [ -S /tmp/.X11-unix/X0 ]; then
    GDK_BACKEND=x11 DISPLAY=:0 command emacs "$@"
  else
    command emacs "$@"
  fi
}

# ## go-grip
export PATH=/opt/go-grip:$PATH

# ### emacs lsps
# python lsp
export PATH=/opt/ty:$PATH

# cmake lsp
export PATH=/opt/neocmakelsp/bin:$PATH

# ### emacs formatters
export PATH=/opt/shfmt/bin:$PATH
export PATH=/opt/taplo:$PATH

### rust config
export RUSTUP_DIST_SERVER=https://mirrors.tuna.tsinghua.edu.cn/rustup

# FZF: use ripgrep as the backend (much faster on large repos)
export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*"'

. "$HOME/.cargo/env"
