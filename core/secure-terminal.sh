#!/bin/bash
# ZERO™ RASHEED — NEON GHOST · Premium Cyberpunk Secure Terminal Banner
# Part of RASHD-TermuxStylePro. Runs on every Termux launch.
# Operator name comes from $SECURE_TERM_NAME (default: RASHEED).
NAME="${SECURE_TERM_NAME:-RASHEED}"
C='\033[38;5;51m';  BC='\033[1;36m'
M='\033[38;5;201m'; BM='\033[1;35m'
G='\033[38;5;82m';  BG='\033[1;32m'
R='\033[38;5;196m'; BR='\033[1;31m'
Y='\033[38;5;226m'; D='\033[2;37m'; N='\033[0m'
COLS=$(tput cols 2>/dev/null || echo 80)
clear

# ---------- 1 · HEX STREAM ----------
hexrain() {
  local HEX='0123456789ABCDEF' i j line
  for ((i=0;i<3;i++)); do
    line=""
    for ((j=0;j<COLS;j++)); do
      if (( RANDOM % 3 == 0 )); then
        if (( RANDOM % 2 == 0 )); then line+="${C}${HEX:$((RANDOM%16)):1}${HEX:$((RANDOM%16)):1} ";
        else line+="${M}${HEX:$((RANDOM%16)):1}${HEX:$((RANDOM%16)):1} "; fi
      else line+="   "; fi
    done
    echo -e "$line${N}"; sleep 0.12
  done
  clear
}

# ---------- 2 · NEON SKULL (red skull, cyan glowing eyes) ----------
skull() {
  echo -e "${R}     ██████████${N}";       sleep 0.15
  echo -e "${R}   ██${C}▀▀▀▀▀▀▀▀▀▀${R}██${N}"; sleep 0.15
  echo -e "${R}  ██  ${C}▄▄▄${R}  ${C}▄▄▄${R}  ██${N}"; sleep 0.15
  echo -e "${R}  ██  ${C}▀▀▀${R}  ${C}▀▀▀${R}  ██${N}"; sleep 0.15
  echo -e "${R}  ██    ${C}▄▄▄▄▄${R}   ██${N}"; sleep 0.15
  echo -e "${R}  ██   ${C}███████${R}  ██${N}"; sleep 0.15
  echo -e "${R}  ██    ${C}▀▀▀▀▀${R}   ██${N}"; sleep 0.15
  echo -e "${R}   ██▄▄▄▄▄▄▄▄▄▄██${N}";       sleep 0.15
  echo -e "${R}    ▀▀▀▀▀▀▀▀▀▀▀▀${N}"
  echo -e "        ${BR}GHOST MODE${N} ${D}//${N} ${BM}ZERO™ RASHEED${N}"
  echo ""
}

# ---------- 3 · RASHEED LOGO (green) ----------
logo() {
  echo -e "            ${R}█▀█ █▀█ █▀█ █▀▀${N}   ${Y}◆${BC} NEON GHOST ${Y}◆${N}"; sleep 0.12
  echo -e "${G}██████╗  █████╗ ███████╗██╗  ██╗███████╗███████╗██████╗${N}"; sleep 0.12
  echo -e "${G}██╔══██╗██╔══██╗██╔════╝██║  ██║██╔════╝██╔════╝██╔══██╗${N}"; sleep 0.12
  echo -e "${G}██████╔╝███████║███████╗███████║█████╗  █████╗  ██║  ██║${N}"; sleep 0.12
  echo -e "${G}██╔══██╗██╔══██║╚════██║██╔══██║██╔══╝  ██╔══╝  ██║  ██║${N}"; sleep 0.12
  echo -e "${G}██║  ██║██║  ██║███████║██║  ██║███████╗███████╗██║  ██║${N}"; sleep 0.12
  echo -e "${G}╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝╚═╝  ╚═╝${N}"
  echo -e "   ${Y}═══════════════════════════════════════════════════${N}"
  echo -e "      ${Y}◆${BC} ZERO${Y}™${BC} RASHEED ${Y}◆${M} PREMIUM CYBER PROTOCOL ${Y}◆${N}"
  echo ""
}

# ---------- 4 · UPLINK BOOT ----------
boot() {
  echo -e "${M}[+] HOOKING GLOBAL SIGNAL ......... ${G}OK${N}"; sleep 0.12
  echo -e "${C}[+] DECRYPTING NEURAL UPLINK ..... ${G}OK${N}"; sleep 0.12
  echo -e "${M}[+] GHOST PROTOCOL : ACTIVE ...... ${G}OK${N}"; sleep 0.12
  echo ""
}

# ---------- 5 · SIGNAL EQUALIZER ----------
eq() {
  local t b H line ch h
  for ((t=0;t<4;t++)); do
    line=""
    for ((b=0;b<16;b++)); do
      H=$(( (RANDOM % 7) + 1 )); ch=""
      for ((h=0;h<H;h++)); do ch+="▰"; done
      if (( RANDOM % 2 == 0 )); then line+="${C}${ch}${N} "; else line+="${BM}${ch}${N} "; fi
    done
    printf "%b" "\r${Y}SIGNAL▸${N} ${line}"
    [[ $t -lt 3 ]] && sleep 0.12
  done
  echo -e ""
  echo ""
}

# ---------- 6 · SYSTEM CORE PANEL (with ROOT + NAME) ----------
panel() {
  local USER_N SHELL_N DEVICE_N KERNEL_N MEM_TOTAL NET_N ROOT_N TIME_N DATE_N RID
  USER_N=$(whoami 2>/dev/null || echo "u0_a000")
  SHELL_N=$(basename "${SHELL:-bash}")
  DEVICE_N=$(getprop ro.product.model 2>/dev/null || echo "Unknown")
  KERNEL_N=$(uname -r 2>/dev/null || echo "Unknown")
  MEM_TOTAL=$(awk '/MemTotal/{printf "%.0fM", $2/1024}' /proc/meminfo 2>/dev/null || echo "?")
  if timeout 1 ping -c1 -W1 1.1.1.1 >/dev/null 2>&1; then NET_N="ONLINE"; else NET_N="OFFLINE"; fi
  ROOT_N="DENIED"
  RID=$(timeout 3 su -c 'id -u' 2>/dev/null)
  [[ "$RID" == "0" ]] && ROOT_N="GRANTED"
  TIME_N=$(date +%H:%M:%S); DATE_N=$(date +%d-%m-%Y)
  row() { printf "${BC}║${N} ${Y}%-11s${N} ${M}•${N} ${G}%-22s${N} ${BC}║${N}\n" "$1" "${2:0:22}"; }
  sep() { echo -e "${BC}╠══════════════════════════════════════════╣${N}"; }
  echo -e "${BC}╔══ ZERO™ RASHEED CORE ─────────────────────╗${N}"
  row "STATUS" "COMPROMISED"; row "OPERATOR" "$NAME"; sep; sleep 0.15
  row "ACCESS" "ROOT / ADMIN"; row "ROOT" "$ROOT_N"; row "USER" "$USER_N"; row "SHELL" "$SHELL_N"; sep; sleep 0.15
  row "DEVICE" "$DEVICE_N"; row "KERNEL" "$KERNEL_N"; row "MEMORY" "$MEM_TOTAL"; sleep 0.15
  row "NETWORK" "$NET_N"; row "TIME" "$TIME_N"; row "DATE" "$DATE_N"
  echo -e "${BC}╚══════════════════════════════════════════╝${N}"
  echo ""
}

# ---------- 7 · GLITCH OUTRO ----------
outro() {
  local GLITCH="GHOST PROTOCOL ACTIVE" SYMS='!@#$%&*?/<>~^' g i j ch
  for ((i=0;i<2;i++)); do
    g=""
    for ((j=0;j<${#GLITCH};j++)); do
      ch="${GLITCH:$j:1}"
      if [[ "$ch" == " " ]]; then g+=" ";
      elif (( RANDOM % 3 == 0 )); then g+="${SYMS:$((RANDOM % ${#SYMS})):1}";
      else g+="$ch"; fi
    done
    printf "%b" "\r${BR}${g}${N}"; [[ $i -eq 0 ]] && sleep 0.15
  done
  echo -e ""
  echo -e "${BR}${GLITCH}${N}"
  echo -e "${BG}●${G} CLEANED${N} ${D}|${N} ${BC}●${C} OPTIMIZED${N} ${D}|${N} ${BR}●${R} PROTECTED: OPENCODE + HERMES${N}"
  echo -e "${D}   Type ${G}zerostatus${D} · ${C}zeroclean${D} · ${M}zerobanner${D}${N}"
  echo ""
}

hexrain
skull
logo
boot
eq
panel
outro
