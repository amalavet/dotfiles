#!/usr/bin/env bash
# G14 GA403WR gaming tuning: files under g14/ go to /, then asusd gets the Manual profile.
# Needs asusctl and nvidia-powerd installed (setup.md steps 1 and 2).
# Usage: sudo bash ~/dotfiles/g14/tune.sh   (output also in /tmp/g14-tune.out)
set -eu
((EUID == 0)) || { echo "run as root: sudo bash $0" >&2; exit 1; }
out=/tmp/g14-tune.out; : > "$out"; chmod 644 "$out"; exec > >(tee -a "$out") 2>&1
here=$(cd "$(dirname "$0")" && pwd)
a() { asusctl "$@" 2>&1 | grep -v 'Multiple asusd' || true; }
grep -qx 1 /sys/class/power_supply/*/online 2>/dev/null || { echo "plug in AC power first: asusd keeps the tuning per power state" >&2; exit 1; }

echo "== files"
install -Dm755 "$here/usr/local/bin/amd-pstate-fix" /usr/local/bin/amd-pstate-fix
(cd "$here" && find etc -type f) | while read -r f; do install -Dm644 "$here/$f" "/$f"; echo "/$f"; done
systemctl daemon-reload
udevadm control --reload

echo "== services"
systemctl mask --now power-profiles-daemon.service
systemctl enable amd-pstate-fix.service amd-pstate-fix-resume.service nvidia-powerd.service nvidia-powerd-after-asusd.service

echo "== asusd: fan curves and tuning (Performance on AC)"
a profile set -a Performance
a profile set Performance
a fan-curve --mod-profile performance --fan cpu --data "40c:25%,55c:35%,62c:45%,68c:60%,74c:75%,80c:90%,86c:100%,95c:100%"
a fan-curve --mod-profile performance --fan gpu --data "40c:25%,52c:35%,60c:45%,66c:60%,72c:75%,77c:90%,82c:100%,90c:100%"
a fan-curve --mod-profile performance --enable-fan-curves true
a profile tuning true
for kv in nv_tgp=95 nv_dynamic_boost=25 nv_temp_target=87 ppt_pl1_spl=55 ppt_pl2_sppt=55 ppt_pl3_fppt=55; do
    a armoury set "${kv%%=*}" "${kv#*=}"
done

echo "== start"
systemctl reset-failed nvidia-powerd.service || true
systemctl restart nvidia-powerd.service
systemctl start amd-pstate-fix.service

echo "== check"
d=/sys/class/firmware-attributes/asus-armoury/attributes
for x in nv_tgp nv_dynamic_boost nv_temp_target ppt_pl1_spl ppt_pl2_sppt ppt_pl3_fppt; do echo "$x=$(cat $d/$x/current_value)"; done
echo "platform_profile=$(cat /sys/firmware/acpi/platform_profile)"
for s in power-profiles-daemon nvidia-powerd amd-pstate-fix amd-pstate-fix-resume; do echo "$s: $(systemctl is-enabled $s.service) $(systemctl is-active $s.service)"; done
a fan-curve --get-enabled
echo "max freq cpu0: $(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq)"
echo "Re-log or reboot for LimitNICE."
