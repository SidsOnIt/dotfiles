$env.config = {
  show_banner: false
  buffer_editor: "hx"
  shell_integration: {
    osc133: false
  }
}
# remove time display
$env.PROMPT_COMMAND_RIGHT = ""

#traversal

alias x = exit

alias home = cd ~
alias hub = cd ~\Hub\
alias config = cd ~\Hub\Config\
alias dotfiles = cd ~\Hub\Config\dotfiles\
alias projects = cd ~\Hub\Projects\
alias coderust = cd ~\Hub\Projects\code\rust
alias codeflutter = cd ~\Hub\Projects\code\flutter
alias desktop = cd ~\Desktop\
alias desk = cd ~\Desktop\
alias downloads = cd ~\Downloads\
alias down = cd ~\Downloads\
alias users = cd C:\Users\
alias c = cd C:\

alias nav = broot
alias refresh = exec nu


def dtree [depth: int = 2] {
    eza --tree --only-dirs --level $depth
}

def ftree [depth: int = 2] {
    eza --tree --level $depth
}


