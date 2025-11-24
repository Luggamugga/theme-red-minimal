function fish_right_prompt
  set_color red
  if git rev-parse --is-inside-work-tree > /dev/null 2>&1
	printf '(%s)' (git symbolic-ref --short HEAD 2>/dev/null)
  end
  printf '%s ' (prompt_pwd)
  set_color normal
end
