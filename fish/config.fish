if status is-interactive
    fastfetch
end

function fish_prompt
    set_color green
    echo -n (prompt_pwd) " > "
end
