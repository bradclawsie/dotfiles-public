alias c="clear"
alias h="history"

if status is-interactive
    set -gx LANG en_US.UTF-8
    set -gx LC_ALL en_US.UTF-8
    
    set -gx HISTFILE $HOME/.histfile
    set -gx HISTSIZE 10000
    set -gx SAVEHIST 10000

    set -gx EDITOR emacsclient
    set -gx ALTERNATE_EDITOR nano
    set -gx VISUAL emacsclient

    set -gx PASSAGE_RECIPIENTS_FILE "$HOME/.passage/recipients"

    if status is-interactive
       keychain add --quiet ~/.ssh/id_ed25519
       keychain env --shell fish | source
    end
    
    if not pgrep -x "emacs" > /dev/null
         emacs --daemon
    end
   
    clear
end

set -gx PAGER less
set -gx PERL_UNICODE AS
set -gx PERL_READLINE_NOWARN yes

if test -d $HOME/bin
    fish_add_path -p $HOME/bin
end
