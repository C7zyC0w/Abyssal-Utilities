#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# alias ls='ls --color=auto'
# alias grep='grep --color=auto'
# PS1='[\u@\h \W]\$ '

alias als='nano ~/.bashrc'

alias refresh='source ~/.bashrc'

alias cd..='cd ..'

alias clr='clear'

alias ff='fastfetch'

alias hf='hyfetch'

alias w11='qemu-system-x86_64 -m 8G -smp 4 -cdrom /home/cow/Documents/Win11_25H2_EnglishInternational_x64.iso  -boot d'

alias startmc='/home/cow/Documents/Cat_Hangout-MC/mc-server/start.sh'

alias replasma='systemctl restart --user plasma-plasmashell'

alias repipe='systemctl --user restart pipewire wireplumber pipewire-pulse'

alias mntwin='sudo mount -t ntfs3 -o ro /dev/nvme0n1p2 /home/cow/mnt/windows'

alias ranpw='python3 /mnt/extended/Users/user/Documents/RanPW/main.py'

alias ytdl='yt-dlp --cookies cookies.txt --js-runtimes node -f "bv+ba/b" --merge-output-format mkv'

alias keytest='sudo evtest'

alias loopback='pactl load-module module-loopback'

alias loopoff='pactl unload-module 536870916'

alias neowofetch='neofetch'

alias mntdc='sudo mount -t hfsplus -o ro /dev/loop0p1 /mnt/Discord'

alias mkfile='touch'

alias drives='lsblk -e7 -o NAME,PATH,TYPE,SIZE,MODEL,SERIAL,TRAN,FSTYPE,MOUNTPOINTS'

umntdc() {
    sudo umount /mnt/Discord
    sudo losetup -d /dev/loop0
}

regpu() {
    local config="$HOME/.config/kdeglobals"
    local backup="$config.backup-$(date +%F-%H%M%S)"

    # Create backup
    cp -a "$config" "$backup" || return 1

    echo "Backup created: $backup"

    # Remove forced software rendering
    kwriteconfig6 --file kdeglobals \
        --group QtQuickRendererSettings \
        --key SceneGraphBackend \
        --delete || return 1

    # Verify configuration
    if grep -A3 -B1 'QtQuickRendererSettings' "$config"; then
        :
    else
        echo "Qt Quick renderer override successfully removed!"
    fi
}

export PATH=$PATH:/home/cow/.spicetify
export PATH="$HOME/development/flutter/bin:$PATH"
