#!/bin/bash
# RASHD Secure Terminal — Termux startup banner.
# Part of RASHD-TermuxStylePro. Runs on every Termux launch.
# Operator name comes from $SECURE_TERM_NAME (default: RASHD).
NAME="${SECURE_TERM_NAME:-RASHD}"
R='\033[1;31m'; G='\033[1;32m'; Y='\033[1;33m'; W='\033[1;37m'; N='\033[0m'
clear

# Matrix-rain intro
COLS=$(tput cols 2>/dev/null || echo 80)
CHARS='01ABCDEF$#@%&*+=<>'
for ((i=0;i<14;i++)); do
  line=""
  for ((j=0;j<COLS;j++)); do
    if (( RANDOM % 3 == 0 )); then
      c=${CHARS:$((RANDOM % ${#CHARS})):1}
      if (( RANDOM % 4 == 0 )); then line+="\033[1;32m$c"; else line+="\033[1;31m$c"; fi
    else
      line+=" "
    fi
  done
  echo -e "$line${N}"
  sleep 0.08
done
clear

echo -e "${R}[!] INITIATING RASHD SECURE TERMINAL ...${N}"; sleep 0.3
echo -e "${G}[ OK ]${R} Loading encrypted kernel modules${N}"; sleep 0.18
echo -e "${G}[ OK ]${R} Establishing secure tunnel [AES-256]${N}"; sleep 0.18
echo -e "${G}[ OK ]${R} Bypassing perimeter firewall${N}"; sleep 0.18
echo -e "${Y}[ WARN ]${Y} Intrusion detection : DISABLED${N}"; sleep 0.18
echo -e "${G}[ OK ]${R} Injecting payload handler${N}"; sleep 0.18
echo -e "${G}[ OK ]${R} Memory protection : ACTIVE${N}"; sleep 0.18
echo -e "${G}[ ROOT ]${R} PRIVILEGE ESCALATION COMPLETE${N}"; sleep 0.25
printf "${G}[#] ROOT ACCESS : GRANTED — WELCOME, %s${N}\n" "$NAME"; sleep 0.3
echo ""

echo -e "${R}██████╗  █████╗ ███████╗██╗  ██╗██████╗ "
echo -e "██╔══██╗██╔══██╗██╔════╝██║  ██║██╔══██╗"
echo -e "██████╔╝███████║███████╗███████║██║  ██║"
echo -e "██╔══██╗██╔══██║╚════██║██╔══██║██║  ██║"
echo -e "██║  ██║██║  ██║███████║██║  ██║██████╔╝"
echo -e "╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚═════╝${N}"
echo ""
echo -e "${Y}      ◆ RASHD — SECURE TERMINAL ◆${N}"
echo ""

# Decrypting bar
for p in $(seq 0 5 100); do
  n=$((p / 5))
  bar=""
  for ((i=0;i<n;i++)); do bar+="█"; done
  for ((i=n;i<20;i++)); do bar+="░"; done
  printf "\r${G}◆ Decrypting : [%s] %s%%${N}" "$bar" "$p"
  sleep 0.05
done
echo ""
echo ""

# Live system info
USER_N=$(whoami 2>/dev/null || echo "u0_a000")
SHELL_N=$(basename "${SHELL:-bash}")
DEVICE_N=$(getprop ro.product.model 2>/dev/null || echo "Unknown")
KERNEL_N=$(uname -r 2>/dev/null || echo "Unknown")
if ping -c1 -W1 1.1.1.1 >/dev/null 2>&1; then NET_N="ONLINE"; NET_C="$G"; else NET_N="OFFLINE"; NET_C="$Y"; fi
TIME_N=$(date +%H:%M:%S)
DATE_N=$(date +%d-%m-%Y)

row() {
  local label="$1" value="${2:0:17}" color="$3"
  printf "${R}│${N} ${Y}%-9s${N} ${R}•${N} ${color}%-17s${N} ${R}│${N}\n" "$label" "$value"
}
sep() { echo -e "${R}├───────────────────────────────┤${N}"; }

echo -e "${R}╭─ ◆ RASHD V1 ◆ ────────────────╮${N}"
row "STATUS" "COMPROMISED" "$Y"
row "OPERATOR" "$NAME" "$Y"
sep
row "ACCESS" "ROOT / ADMIN" "$G"
row "USER" "$USER_N" "$G"
row "SHELL" "$SHELL_N" "$G"
sep
row "DEVICE" "$DEVICE_N" "$W"
row "KERNEL" "$KERNEL_N" "$W"
sep
row "NETWORK" "$NET_N" "$NET_C"
row "TIME" "$TIME_N" "$W"
row "DATE" "$DATE_N" "$W"
echo -e "${R}╰───────────────────────────────╯${N}"
echo ""

# Glitch outro
GLITCH="HACK THE SYSTEM"
SYMS='!@#$%&*?/<>~^'
for ((i=0;i<4;i++)); do
  g=""
  for ((j=0;j<${#GLITCH};j++)); do
    ch="${GLITCH:$j:1}"
    if [[ "$ch" == " " ]]; then g+=" ";
    elif (( RANDOM % 3 == 0 )); then g+="${SYMS:$((RANDOM % ${#SYMS})):1}";
    else g+="$ch"; fi
  done
  printf "\r${R}%s${N}" "$g"
  sleep 0.12
done
printf "\r${R}%s${N}\n" "$GLITCH"
