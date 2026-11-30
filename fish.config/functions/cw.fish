function cw --description "Show the source of a command (cat which)"
    if test (count $argv) -ne 1
        echo "Usage: cw <command>"
        return 2
    end

    # fish functions have no file on PATH; show their definition instead
    if functions -q $argv[1]; and not command -q $argv[1]
        if type -q bat
            functions $argv[1] | bat --language fish
        else
            functions $argv[1]
        end
        return
    end

    set -f target (command -s $argv[1])
    or begin
        echo "cw: '$argv[1]' not found" >&2
        return 1
    end

    if type -q bat
        bat $target
    else if type -q batcat # Debian/Ubuntu package name
        batcat $target
    else if set -q PAGER
        $PAGER $target
    else if type -q less
        less -FR $target
    else
        cat $target
    end
end
