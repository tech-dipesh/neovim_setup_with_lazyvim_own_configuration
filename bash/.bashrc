# 1. ENVIRONMENT, HISTORY & PROMPT
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export PNPM_APPROVE_BUILDS=true
export PATH="$PATH:/d/Documents/platform-tools:/c/Users/DIPESH/.local/bin"

# Better History Management
export HISTCONTROL=ignoreboth:erasedups
export HISTSIZE=10000
export HISTFILESIZE=20000
shopt -s histappend
# Postgres
export PGHOST="localhost"
export PGPORT="5432"
export PGDATABASE="postgres"
export PGUSER="postgres"
bind 'set enable-bracketed-paste off'

# Fast Git Prompt
_git_ps1() {
  local b=$(git branch --show-current 2>/dev/null)
  [ -n "$b" ] && echo "  $b "
}

PS1='\[\033]0;$TITLEPREFIX:$PWD\007\]'
PS1+='\n\[\033[1;95m\]≡ƒñ╡ Dipesh\[\033[0m\]'
PS1+=' \[\033[30;106m\] ≡ƒôü \W \[\033[0m\]'
PS1+='\[\033[30;102m\]`_git_ps1`\[\033[0m\]'
PS1+='\n\[\033[1;32m\]Γ₧£\[\033[0m\] '

# Window title update
PROMPT_COMMAND='echo -ne "\033]0;${PWD##*/}\007"'

# 2. NAVIGATION & FILES
alias .1="cd ../" ; alias .2="cd ../../" ; alias .3="cd ../../../" ; alias .4="cd ../../../../"
alias ~="cd ~" ; alias d="cd /d/" ; alias c="cd /c/"
alias pr="cd ~/Downloads/Project"
alias job="cd ~/Downloads/Project/Job\ Portal"
alias st="cd /d/Downloads/'Study Material'/"
alias oa="cd '/d/Downloads/Study Material/Online_Assessments'"
alias github="cd D:/Desktop/github"
alias workspace="cd ~/Documents/Future\ Learn/workspace"
alias backend='cd ~/Downloads/Study\ Material/Backend\ Revision'
alias frontend='cd ~/Downloads/Study\ Material/Frontend\ Revision'
alias common="cd D:/Documents/Less\ Common/"
alias java5='cd "/c/Users/DIPESH/Downloads/Study Material/Java-5th-Sem"'

alias ls='ls --color=auto'
alias ll='ls -la --color=auto'
alias l='ls -l --color=auto'
alias lt="ls -ltr"
alias lh="ls -lh"
alias ld="ls -d */"
alias rm="rm -i"
alias tree='tree -F -I "node_modules|.venv|venv|uv.lock|package-lock.json|pnpm-lock.yaml"'

# 3. GIT ALIASES
alias gs='git status'
alias gd='git diff --color'
alias gl='git log --graph --all --color --pretty=format:"%C(yellow)%h%C(reset) - %C(green)(%cr)%C(reset) %s %C(red)%d%C(reset)"'
alias gpom="git push origin main"
alias gcm="git checkout -b main"
alias gbm="git branch -M main"
alias push="git push"
alias gr="git restore"
alias grs="git reset --soft HEAD~1"
alias gaaa="git ls-files --others --exclude-standard | xargs git add"
alias add="git add ."
alias gaa="git add --all"
ga() { git add "$@"; }
gc() { git commit -m "$1"; }

# 4. DEV & TOOLS
alias cvite="pn create vite@latest . -- --template react-ts --rolldown --immediate"
alias nextjs="pn create next-app@latest"
alias dev='npm run dev'
alias nrd="npm run dev"
alias nrb="npm run backend"
alias nrf="npm run frontend"
alias nt="npm test"
alias ni="npm i"
alias ns="npm start"
alias ignore="pnx gitignore Node"
alias vercel="pnx vercel"
alias live-server="pnx live-server"
alias nodemon="pnx nodemon"
alias update="pnpm self-update"
alias pio="pnpm install --prefer-offline"
alias approve="pn approve-builds"
alias uvdev="uv run uvicorn src.server:app --reload"
alias llm="ollama run qwen2.5:3b"
alias qwen="qwen.cmd"
alias random="node -e \"console.log(crypto.randomUUID())\""
alias cpen="cat .env.example >> .env"

# Docker
alias dps="docker ps -a"
alias dcu="docker-compose up -d"
alias dlog="docker-compose logs -f"
alias dcd="docker-compose down"
alias di="docker images -a"
alias dip="docker image prune"
alias redis="docker exec -it my-redis redis-cli"
alias monkeytype="docker run --publish 5000:5000 themythologist/monkeytype:frontend-latest"
alias ubuntu="docker run -it -v my_secure_volume:/root ubuntu"
dex() { docker exec -it "$1"; }
db() { docker build -t "$1" .; }

# Editors & Shells (Renamed 'bash' to 'eb' to prevent accidents)
alias eb="vim ~/.bashrc"
alias profile="vim ~/.bash_profile"
alias vimrc="vim ~/.vimrc"
alias nv='/c/Program\ Files/Neovim/bin/nvim.exe'
source_file() { source ~/.bashrc; }
alias source="source_file"

# Network & Misc
alias wc='warp-cli connect' ; alias wd='warp-cli disconnect' ; alias ws='warp-cli status'
alias fast="speedtest"
alias count="find . -type f | grep -c \"^\""
alias render='/c/cli-tools/render.exe'
alias redis-cli='/c/Program\ Files/Memurai/memurai-cli.exe'
alias plogin="psql -U postgres -h 127.0.0.1"
alias ffmpeg='cd /d/Desktop/ffmpeg'
alias clip='clip.exe' # <-- NEW: Copy output to Windows clipboard
alias paste="powershell.exe Get-Clipboard"

alias myip="curl -s ifconfig.me && echo"

# 5. FUNCTIONS

yt(){
    yt-dlp -f "bv*[height<=720]+ba/b[height<=720]" "$1"
}
ytc(){
    yt-dlp --cookies mycookies.txt --js-runtimes node -f "bv*[height<=720]+ba/b[height<=720]" "$1"
}
ytf(){
    yt-dlp --cookies-from-browser firefox --remote-components ejs:github -f "bv*[height<=480]+ba/b[height<=480]" "$1"
}
ytfs(){
    yt-dlp --cookies-from-browser firefox --remote-components ejs:github -f "bv*[height<=360]+ba/b[height<=360]" "$1"
}
audio(){
    yt-dlp --cookies-from-browser firefox --remote-components ejs:github -x --audio-format mp3 "$1"
}
playlist(){
    yt-dlp -f "bestvideo[height<=720]+bestaudio/best[height<=720]" --merge-output-format mp4 -o "%(playlist_title)s/%(playlist_index)02d - %(title)s.%(ext)s" "$1"
}

# --- Search & Count ---
nuke() { rm -rf node_modules pnpm-lock.yaml && pnpm install; }

topcount () {
    rg --files -uu --glob '!**/{.next,node_modules,.venv,venv,__pycache__,.pytest_cache,.cache,dist,.git}/**' --glob '!**/*.{pyc,lock,gz,zip,tar,rar,7z,tsbuildinfo,env,md,pdf,png,jpg,jpeg,gif,webp,ico,svg,mp4,mov,avi,mkv,webm,flv}' --glob '!**/pnpm-lock.yaml' --glob '!**/package-lock.json' --glob '!**/yarn.lock' | tr '\\' '/' | xargs wc -l 2> /dev/null | sort -rn | head -n 6
}

finda() {
    rg -i -n --glob='!**/{node_modules,.next,.venv,venv,__pycache__,.pytest_cache,.cache,dist,.git}/**' --glob='!**/*.{lock,gz,pyc,zip,tar,rar,7z,tsbuildinfo,env,md,pdf,png,jpg,jpeg,gif,webp,ico,svg,mp4,mov,avi,mkv,webm,flv}' --glob '!**/pnpm-lock.yaml' --glob '!**/package-lock.json' --glob '!**/yarn.lock' "$@"
}

catall() {
    rg . -uu --no-messages --glob '!**/{.next,node_modules,.venv,venv,__pycache__,.pytest_cache,.cache,dist,.git}/**' --glob '!**/*.{lock,gz,pyc,zip,tar,rar,7z,tsbuildinfo,env,md,pdf,png,jpg,jpeg,gif,webp,ico,svg,mp4,mov,avi,mkv,webm,flv}' --glob '!**/pnpm-lock.yaml' --glob '!**/package-lock.json' --glob '!**/yarn.lock'
}

mkcd() { mkdir -p "$1" && cd "$1"; }
hg() { history | grep "$1"; }
gex() { grep -rnw . --exclude-dir="${1:-.git}" --exclude-dir=node_modules; }

ff() {
  if command -v fd &>/dev/null; then
    fd --type f --color=always \
      --exclude "*.png" --exclude "*.jpg" --exclude "*.jpeg" --exclude "*.gif" --exclude "*.ico" \
      --exclude "*.pdf" --exclude "package-lock.json" --exclude "pnpm-lock.yaml" --exclude "yarn.lock" \
      "$1" | fzf --ansi
  else
    find . -type f \
      ! -path "*/.*" ! -path "*/node_modules/*" ! -path "*/vendor/*" ! -path "*/dist/*" ! -path "*/build/*" \
      ! -name "*.png" ! -name "*.jpg" ! -name "*.jpeg" ! -name "*.gif" ! -name "*.ico" \
      ! -name "*.pdf" ! -name "*.zip" ! -name "*.tar.gz" ! -name "package-lock.json" ! -name "pnpm-lock.yaml" ! -name "yarn.lock" \
      2>/dev/null | grep -i "$1" | fzf
  fi
}

# --- NEW: Universal Extractor ---
extract () {
  if [ -f "$1" ] ; then
    case "$1" in
      *.tar.bz2)   tar xjf "$1"     ;;
      *.tar.gz)    tar xzf "$1"     ;;
      *.bz2)       bunzip2 "$1"     ;;
      *.rar)       unrar x "$1"     ;;
      *.gz)        gunzip "$1"      ;;
      *.tar)       tar xf "$1"      ;;
      *.tbz2)      tar xjf "$1"     ;;
      *.tgz)       tar xzf "$1"     ;;
      *.zip)       unzip "$1"       ;;
      *.7z)        7z x "$1"        ;;
      *)           echo "'$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Kill Process
killport() {
  local port=$1
  if [ -z "$port" ]; then
    echo "Usage: killport <port_number>"
    return 1
  fi
  local pid=$(netstat -ano | grep ":$port " | grep LISTENING | awk '{print $5}' | head -n 1)
  if [ -n "$pid" ]; then
    taskkill //PID $pid //F
  else
    echo "No process found on port $port"
  fi
}

# --- Java/C++ Builders ---
jrun() { local file="${1%.java}"; javac "$file.java" && java "$file"; }
crun() { local file="${1%.cpp}"; g++ "$file.cpp" -o a && ./a.exe; }
jarun() {
  local filepath="$1"
  local dir=$(dirname "$filepath")
  local pkg=$(awk '/^[[:space:]]*package[[:space:]]/ {gsub(/;|package[[:space:]]+/,""); print; exit}' "$filepath")
  local class_name=$(awk '/^[[:space:]]*(public[[:space:]]+)?class[[:space:]]+/ { for(i=1; i<=NF; i++) { if($i == "class") { print $(i+1); exit; } } }' "$filepath")
  javac "$filepath" && {
    if [ -n "$pkg" ]; then
      local root_dir=$(echo "$dir" | sed "s|/$(echo $pkg | sed 's|\.|/|g')\$||")
      java -cp "$root_dir" "${pkg}.${class_name}"
    else
      java -cp "$dir" "$class_name"
    fi
  }
}

# --- Terminal Rename ---
rename-term() {
    read -p "Enter new terminal name: " new_title
    echo -ne "\e]2;$new_title\a"
}
bind '"\eOQ": "rename-term\n"'

# --- NEW: Interactive FZF History (Ctrl+R) ---
eval "$(fzf --bash)"

bind -x '"\C-r": __fzf_history__'
export OPENAI_BASE_URL="https://api.groq.com/openai/v1"
export QWEN_MODEL="llama-3.1-8b-instant"