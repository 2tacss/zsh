_init_cache() {
    # pyenv reload
    local cache_file="$HOME/.cache/zsh/$1"
    local hash_file="$HOME/.cache/zsh/$1.hash"
    local init_cmd="$2"
    local bin_path="$(whence -p ${init_cmd%% *})"
    local current_hash=$(md5sum "$bin_path" 2>/dev/null | cut -d' ' -f1)

    mkdir -p "$HOME/.cache/zsh"

    if [[ ! -f "$cache_file" ]] || [[ "$current_hash" != "$(cat "$hash_file" 2>/dev/null)" ]]; then
        eval "$init_cmd" > "$cache_file"
        echo "$current_hash" > "$hash_file"
    fi
    source "$cache_file"
}

_load_combined_sources () {
    local source_dir="$HOME/.config/zsh/config-sources"
    local seq_file="$source_dir/load.sequence"
    
    while read -r filename || [[ -n "$filename" ]]; do
        [[ "$filename" =~ ^#.* ]] || [[ -z "$filename" ]] && continue
        [[ -f "$source_dir/$filename" ]] && source "$source_dir/$filename"
    done < "$seq_file"
}



# Fastfetch and Toggle Terminal Mode
# Managing by ZTE
_run_startup_logic() {
    if [[ "$IS_ZEN" == "1" ]]; then
        add-zsh-hook -d precmd _run_startup_logic
        return
    fi

    local ff_conf="$THM_CURRENT/fastfetch.jsonc"

    if [[ -z "$QUIET_START" && -f "$ff_conf" ]]; then
        fastfetch --config "$ff_conf"
    fi

    add-zsh-hook -d precmd _run_startup_logic
}
