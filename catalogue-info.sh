prodkey="/home/mariomasta64/Desktop/prod.keys"
nstool="/home/mariomasta64/Desktop/nstool" # https://github.com/jakcron/nstool
img2raw="/home/mariomasta64/.cargo/bin/img2raw" # https://github.com/tomcrypto/img2raw
#imagemagick needed
printf "%b" '\x49\x5A\x41\x52\x54\x31\x0A\x00' > artwork.bin # (last byte will be replaced with entry counts)
counter=0 # fix off by one error in iz2s-cheese

# declare -A name_replacements

declare -A app_replacements
declare -A info
# name_replacements["byizmysh"]='IZMYSH'
# name_replacements["s8n"]='aveao'

app_replacements["akira-ounce"]='akira'
app_replacements["ouncedonut"]='ounce-donut'
app_replacements["switch_internal_speakers_nro"]='internal-speakers'
app_replacements["green-nx_switch-2"]='green-nx'
app_replacements["dolphin-nx2"]='dolphin'
app_replacements["gba-kaihen"]='mgba'
app_replacements["openrct2-switch"]='openrct2'
app_replacements["openrct2-switch"]='openrct2'
app_replacements["nces-switch2"]='nces'
app_replacements["bad-apple-switch"]='bad-apple'
app_replacements["switchfin"]='switchfin-nx2'
app_replacements["abreloaded_nx2"]='abreloaded'
app_replacements["ounce-nxengine-evo"]='nxengine-evo'
app_replacements["switch2-gamevault"]='game-vault'
app_replacements["punktfunk-client-switch2"]='punktfunk'
#app_replacements["ppsspp-nx2"]='PPSSPP-Replace' # special case
app_replacements["eden-switch2-poc"]='eden'
app_replacements["pkforge-switch2"]='pkforge'

version_replacements["pkforge-switch2"]='pkforge'

info["vacootube"]='VacooTube	IZMYSH	Media	Watch YouTube on Switch 2 with a TV-style interface. Requires VacooTube on a Linux PC and an active IZ2S connection.'
info["blitbun"]='BlitBun	IZMYSH	Tools	Stream PC video and audio to Switch 2. Requires BlitBun on a Linux PC and an active IZ2S connection.'
info["iz2s-cheese"]='IZ2S Cheese	IZMYSH	Tools	Browse and install Switch 2 homebrew.'
info["kaiplayer"]='KaiPlayer	mizuiroame	Media	Listen to music stored on your SD card with a native audio player made for Switch 2.'
info["sw2nes"]='SW2NES	Rodpad	Emulators	Play your local NES and Famicom games on Switch 2. Includes save states and on-screen playback settings.'
info["checkpoint"]='Checkpoint	FlagBrew / wowilookgood	Tools	Back up and restore game saves from a console interface.'
info["pksm"]='PKSM	FlagBrew / wowilookgood	Tools	Manage compatible Pokemon game saves and organize local collections.'
info["nxgallery"]='NXGallery	iUltimateLP / wowilookgood	Media	View console captures and transfer them to a browser over your local network.'
info["akira"]='Akira	Chiaki-ng contributors	Media	Stream from your own PlayStation over Remote Play.'
info["ounce-donut"]='Ounce Donut	Rix565	Games	A small animated ASCII donut demo for Switch 2.'
info["kaitube"]='KaiTube	Sank-kab	Media	Experimental native YouTube client for Switch 2.'
info["internal-speakers"]='Force Internal Speakers	souldbminerr / paulocode	Tools	Route sound to the built-in speakers while the console is docked.'
info["green-nx"]='Green-NX	davidkalil10 / atjike	Media	Cloud gaming client for Switch 2. Requires a compatible account and internet connection.'
info["dolphin"]='Dolphin	MegaCadeDev / Dolphin team	Emulators	Early test port of Dolphin for Switch 2: GameCube and Wii emulation with Vulkan and JIT. Supply your own games. USB drives are not supported; performance and graphics vary by game.'
info["mgba"]='mGBA	jackspence7 / mGBA team	Emulators	Native mGBA port for Switch 2 homebrew. Play your own GBA games with sound, save states and screen modes. GB/GBC support is present but was not tested by the port author.'
info["kaizhar"]='Kaizhar	wowilookgood / Azahar team	Emulators	Unofficial Azahar 3DS emulator for Switch 2 with Vulkan, JIT and several screen layouts. Put your own decrypted games in /switch/Kaizhar/roms. First launches compile shaders; encrypted CIA files are refused.'
info["openrct2"]='OpenRCT2	souldbminerr / OpenRCT2 team	Games	Switch 2 port of OpenRCT2 with mouse and gamepad controls. Requires your own RollerCoaster Tycoon data in /switch/openrct2/rct2/ (or rct1/ for RCT1). The download contains the engine, not the original game.'
info["90dns-tester"]='90DNS Tester	souldbminerr / 90DNS Tester contributors	Tools	Run DNS checks on Switch 2 to inspect Nintendo domain blocking. Displays test results; it does not change your console network settings.'
info["nces"]='Nic Cage Eats Stuff	PennyLoafer / Cart1416	Games	Switch 2 port of Nic Cage Eats Stuff. A small arcade homebrew game published as a standalone NRO.'
info["bad-apple"]='Bad Apple!	souldbminerr	Media	Bad Apple audiovisual demo, using the dedicated Ounce build for Switch 2. This is the Switch 2 release, not the separate Switch 1 binary.'
info["izpsx"]='IZPSX	IZMYSH	Emulators	Play your PlayStation games on Switch 2. Requires IZ2S and your own BIOS and game files.'
info["cemu-nx2"]='Cemu-NX2	TheAJLive / Cemu team	Emulators	Wii U emulator for Switch 2 under kaiHEN. Requires your own games and about 5.5 GiB of homebrew heap. USB drives and SaltyNX are not supported.'
info["dekopon"]='Dekopon for Switch 2	Olmectron / Dekopon contributors	Emulators	Nintendo 3DS emulator, using the Switch 2 port by Olmectron. Supply your own games. Shader caches rebuild after updating; asynchronous shader compilation is experimental.'
info["sw2transfer"]='SW2Transfer	Rodpad	Tools	Multi-connection file transfer and file management server for Switch 2. Use the upstream sw2xfer.py client on your PC; see the repository for setup.'
info["moader"]='Moader	H644b	Tools	Mod manager with console and browser interfaces. Requires a compatible Moader resident backend and matched patched HEN, installed separately. This download installs the console app only; follow the repository installation guide.'
info["brewstore"]='Brewstore	HerXayah	Tools	Homebrew catalog and downloader for Switch 2. Requires the upstream hbmenu/brewloader setup. This download installs brewstore.nro only; follow the repository instructions for the remaining setup.'
info["blacklist-tool"]='blacklist-tool	aveao	Tools	System utility to inspect or modify the Switch 2 FunctionBlackList. Write operations persist across reboots and may affect Nintendo service access. Follow the upstream instructions. This is the latest release with a published Switch 2 NRO.'
info["switchfin-nx2"]='Switchfin NX2	Lucaspec72 / Switchfin contributors	Media	Native Jellyfin client using the Switch 2 port by Lucaspec72. Requires access to your Jellyfin server. This is the dedicated Switch 2 build.'
info["nx-torrent-player"]='NX Torrent Player	shodowlo	Media	Native media player for Switch 2 with Stremio-style streaming features. This entry uses the dedicated NX2 binary; an internet connection and upstream setup may be required.'
info["switch2now"]='Switch2NOW	davidkalil10 / Blade-Punisher	Media	Native GeForce NOW client for Switch 2. Requires a GeForce NOW account, a supported region and an internet connection. Uses the dedicated Switch 2 build.'
info["sw2snes"]='SW2SNES	Rodpad / Snes9x contributors	Emulators	SNES emulator for Switch 2 using Snes9x, with save states, rewind and shaders. Supply your own games in /roms/snes or select another folder in Settings. Version 1.0.1 is the current published release.'
info["stremnx2"]='StremNX2	davidkalil10 / denpingus	Media	Unofficial Stremio client using the dedicated Switch 2 build. Requires your own configured add-ons and network access. Launch with full application memory; see the repository for setup.'
info["nhse"]='NHSE	sh00kapic / NHSE contributors	Tools	Animal Crossing: New Horizons save editor for Switch 2. Close the game before editing; saves are backed up when opened and written when you confirm Save. Includes console and SD save editing; some desktop features are unavailable.'
info["kairadio"]='KaiRadio	mizuiroame	Media	Internet radio and podcast player for Switch 2 under kaiHEN. Find stations on a globe, by country, genre or name, and save favourites. Requires a network connection; configuration is stored next to the application.'
info["abreloaded"]='Angry Birds Reloaded wrapper	githubuser77777 / aks796	Games	Native Android compatibility wrapper for Angry Birds Reloaded 2.2.16218. Requires your own APK libraries, assets and cursor images in /switch/abreloaded, plus kaiHEN ldr:ro support. This download installs only the wrapper; follow the repository setup guide.'
info["nxengine-evo"]='NXEngine-evo (Switch 2)	ya-v-ia / NXEngine-evo contributors	Games	Switch 2 port of the open-source NXEngine-evo engine for Cave Story. This entry uses the Ounce build. Follow the repository for game resources and controls; user data is stored relative to the NRO location.'
info["super-moonlight-nx2"]='Super Moonlight NX2	davidkalil10 / Azkali	Media	Stream PC games from Sunshine over LAN or the built-in Tailscale tunnel. Requires a Sunshine host and kaiHEN 20261114c or newer. Select H.264 in Settings before streaming; the release notes report an AV1 startup issue.'
info["game-vault"]='Game Vault	flex36ty / Game Vault contributors	Tools	Game and save backup, restore and file transfer utility for Switch 2. Requires the separately installed compatible kaiHEN fsipc-v1 runtime and SD helpers. This download updates only the app; follow the upstream runtime guide. Full backup/restore verification is still pending upstream.'
info["punktfunk"]='PunktFunk	d0vere / punktfunk contributors	Media	Stream PC games to Switch 2 over your home network. Requires the punktfunk host on your PC, kaiHEN and full application memory. Handheld mode is recommended by the port author; pair with the PIN shown by your host.'
info["kaidump"]='KaiDump	BlafKing	Tools	Export your installed games, updates, DLC, ExeFS and RomFS to SD, FTP or USB. Requires kaiHEN 20261117b or newer and sufficient storage. Experimental; read the repository requirements before use.'
info["ppsspp-davidkalil"]='PPSSPP (davidkalil10)	davidkalil10 / PPSSPP contributors	Emulators	PSP emulator port for Switch 2 with Vulkan and kaiHEN JIT. Supply your own games and launch with full application memory. This is davidkalil10s fork; the separate XITRIX fork adds experimental GameShare. Optional frame generation needs your own Lossless.dll.'
info["ppsspp-xitrix"]='PPSSPP (XITRIX GameShare)	XITRIX / PPSSPP contributors	Emulators	Separate PPSSPP port for Switch 2 under kaiHEN. Includes experimental GameShare for local multiplayer with a second, unmodified Switch. Supply your own PSP games; see upstream for supported GameShare setup. This is distinct from davidkalil10s fork.'
info["sw2ps2"]='SW2PS2	Rodpad / OunceSX2 contributors	Emulators	Early PlayStation 2 emulator for Switch 2 under kaiHEN, based on OunceSX2. Supply your own BIOS in /bios/ps2 and game dumps in /roms/ps2, or configure other folders. Includes per-game settings, save states and experimental Multitap support.'
info["vita3k-nx2"]='Vita3K-nx2 (davidkalil10)	davidkalil10 / Vita3K contributors	Emulators	Experimental PS Vita emulator for Switch 2 using Vulkan and kaiHEN JIT. Launch with full application memory. Install firmware and fonts using the launcher or the upstream manual procedure; supply your own games and required licenses. Firmware and game data are not included.'
info["toronja"]='Toronja (Switch 2)	Olmectron / Azahar and Dekopon contributors	Emulators	Nintendo 3DS emulator fork with Switch 2 rendering improvements and experimental GameShare. Uses the dedicated Switch 2 build; provide your own game dumps. On first launch it can rename /switch/dekopon to /switch/toronja and move existing data; back up that folder if keeping both apps.'
info["eden"]='Eden (Switch 2 PoC)	Olmectron / Eden contributors	Emulators	Experimental Switch 1 emulator running on Switch 2 under kaiHEN. Supply your own games and keys in /switch/eden/.local/share/eden/keys/. Expect crashes, stutter and missing graphics; one player, no touch or guest networking. No games, keys or firmware are included.'
info["jksv-ns2"]='JKSV-NS2	Aster145 / J-D-K (JK)	Tools	Save manager port for Switch 2 under kaiHEN. Back up and restore saves; backups are stored in /JKSV/. Close games before restoring. The interface defaults to Simplified Chinese; English and Japanese are available in Settings after restarting.'
info["ouncemtp"]='OunceMTP	venustrikes	Tools	USB MTP file transfer between a PC and the Switch 2 SD card. Connect a USB data cable and use an MTP-capable file manager on the PC. No network connection is required.'
info["pkforge"]='PKForge (Switch 2)	sh00kapic / PKForge contributors	Tools	Offline Pokemon save editor for Switch 2. Place exported save copies in /switch/PKForge/saves/ and export edits to /switch/PKForge/exports/. Optional portraits and local Mystery Gift catalogs are configured separately; editing works without them. Keep backups of your original saves.'
info["chromium-nx"]='Chromium NX (Switch 2)	shodowlo	Tools	Experimental Chromium browser using the dedicated Switch 2 launcher under kaiHEN. On first start it downloads the separate chromium-full.ext4 image (about 411 MiB), or place that image in /switch/chromium-nx/ manually. Requires enough free SD space and network access for online browsing.'
info["ouncecord"]='OunceCord	nyathea	Media	Experimental third-party Discord client for Switch 2 under kaiHEN. Supports sign-in with 2FA, messages, reactions and console capture sharing. Requires a Discord account and network access. Upstream warns that third-party clients conflict with Discords terms and may put accounts at risk.'


info["gamepad-media-center-aggregator"]='GMCA	thcolin	Tools	GMCA is one native, controller-first client. Point it at any media center - Plex, Jellyfin, Emby or Stremio - and run it on any device you left in a drawer: Nintendo Switch, Nintendo Switch 2 (beta), PS Vita or a Raspberry Pi wired to the TV. The interface never changes; only the accent colour and the tabs follow your server. Also runs on Windows, macOS, Linux and PS4.'
info["ns2-fwftp"]='NS2 Firmware Dumper FTP	onijuiku-rgb	Tools	A kaiHEN homebrew app (NRO) that serves your Switch 2s installed system firmware (every system program and system data title) over read-only FTP on port 1337, so you can copy it to a PC.'
info["ouncesx2"]='OunceSX2	nyathea	Emulators	OunceSX2 is a free and open-source PlayStation 2 (PS2) emulator based on PCSX2. Its purpose is to emulate the PS2s hardware, using a combination of MIPS CPU Interpreters, Recompilers and a Virtual Machine which manages hardware states and PS2 system memory.'
info["switch2iptv"]='IPTV Player	davidkalil10	Media	IPTV player for Nintendo Switch 2 (kaiHEN/ounce-hbmenu), adapted from the original gomprime/switchiptv project, written in C++ with borealis (native UI with controller navigation) and mpv/FFmpeg for playback.'
info["netsurf-switch2"]='NetSurf	davidkalil10	Tools	A port of the NetSurf browser engine to Nintendo Switch 2 (ounce-devkit / libounce + OunceVK) and Nintendo Switch 1 (devkitA64 / libnx). Verified rendering real sites over HTTPS on hardware.'
info["seedswap"]='SeedSwap	Hinoaaaaaf212	Tools	SeedSwap lets you play Switch 1 games on a Switch 2 by running them in place of Seedsow Lullaby or another installed Switch 1 game.'
info["switch2homebrew-store"]='Switch 2 Homebrew Store	coldbreathAI	Tools	Native homebrew catalog and store for Nintendo Switch 2.'
info["kaivideo"]='KaiVideo	mizuiroame	Media	Video player for Switch 2 under kaiHEN: films and series from the SD card, a network folder (SMB, WebDAV, FTP, SFTP) or your own Jellyfin, Emby or Plex server, with hardware H.264/VP9/AV1, downloads for offline viewing, Live TV, your own IPTV list and Stremio addons. Nothing is bundled; configuration is stored next to the application.'
info["vita3k-nx"]='Vita3K-NX2 (NaGaa95 GameShare)	NaGaa95 / Vita3K contributors	Emulators	Vita3K is an experimental PlayStation Vita emulator for Windows, Linux, macOS and Android.'
info["dolphin-nx"]='Dolphin-NX (NaGaa95 GameShare)	NaGaa95 / Dolphin contributors	Emulators	Dolphin is an emulator for running GameCube and Wii games on Windows, Linux, macOS, and recent Android devices. Its licensed under the terms of the GNU General Public License, version 2 or later (GPLv2+).'
info["kaireader"]='KaiReader	mizuiroame	Media	Book and comic reader for Switch 2 under kaiHEN: your DRM-free EPUB, PDF, CBZ, CBR, FB2, MOBI and TXT from the SD card, a network folder (SMB, WebDAV, FTP, SFTP) or your book server (Calibre-Web, Kavita, Komga), plus public-domain books from Project Gutenberg and Standard Ebooks. Configuration is stored next to the application.'
info["local-update-tool"]='Local Update Tool	AlexTech01	Tools	Homebrew tool for modded Switch 2s running kaiHEN to allow installing game updates from other consoles through "Match Version With Local Users" that would normally be rejected.'
info["iztwins2"]='IZtwiNS2	IZMYSH	Media	IZtwiNS2 is a standalone Twitch client for Nintendo Switch 2. Browse live channels and categories, watch streams, videos and clips, and read or send Twitch chat from the console.'
info["cheeky-nands"]='Cheeky Nands	aveao	Tools	Switch 2 homebrew to read NAND partitions and dump them to an SD card or over network to a PC.'
info["sshd-switch2"]='SSHD	shubshub	Tools	An SSH and SFTP server for a Switch 2 running kaiHEN. It lets you copy files to and from the SD card from your PC, and start homebrew from the command line. Login uses SSH keys only; there are no passwords. It listens on port 2222, because the Switch doesnt let homebrew use ports below 1024.'
info["buttonbreakswitch2"]='Button Break	StrongEnough295	Tools	Button Break is a very simple game made in order to test basic functionality of controllers'
info["kaivesper"]='KaiVesper	Sank-kab	Tools	KaiVesper is a standalone native Switch 2 homebrew application (1280×720 anti-aliased GUI with D-Pad, Analog Stick, and Touchscreen support) that manages unencrypted Switch 2 (SW2) and Switch 1 (SW1) ExeFS + RomFS profiles directly from the console — with zero-reboot Hot-Swapping, an automatic Console Host scanner, built-in on-console romfs.bin packing, and per-profile Same-Account Save Isolation.'
info["n-launcher"]='N Launcher	davidkalil10	Tools	Nintendo Switch 2 homebrew for preparing and launching NUP backups directly on the console, without building a separate NRO for each game on a PC. The same browser accepts single-file NUPs and split .nup folders containing'
info["kailocale"]='KaiLocale	thedavidweng	Tools	KaiLocale is a native system language switcher for Switch 2 consoles running kaiHEN. The project is still experimental. KaiLocale works completely offline, installs no background services, and only updates the confirmed system language without modifying region, account, firmware, or save data.'
info["wiliwili-plus"]='wiliwili-plus	thedavidweng	Media	A unified enhancement branch based on xfangfang/wiliwili (v1.6.0), maintained by thedavidweng, focusing on enhancing the playback experience on modern consoles and desktops'
info["nx2-brewrun"]='NX2 BreRun	IZMYSH / nx2-relink contributors	Emulators	Browse and launch compatible Nintendo Switch 2 game backups in NUP format from the SD card. Use dumps of games you own.'
info["kaicards"]='KaiCards	mizuiroame	Tools	Flashcards for Switch 2 homebrew (kaiHEN): study your Anki decks (.apkg/.colpkg) with Again/Hard/Good/Easy, FSRS-6 or SM-2, furigana, cloze, pictures and sounds. Not affiliated with Anki.'

# MAKE SURE ENTRIES ARE SHORT TOO LONG AND IT WILL FAIL TO LOAD KEEP IT TO 2 LINES

execute() {
echo
echo "github: ${github}"
repository="${github%\/releases*}" #before
end="${github//${repository}\/releases\/download\//}"
echo "end: ${end}"
version="${end%\/*}" #before
version="${version//v/}"
filename="${end#*\/}" #after
echo "filename: ${filename}"
echo "version: ${version}"
repobase="${repository//https:\/\/github.com\//}"
echo "repobase: ${repobase}"
dev="${repobase%\/*}" #before
name="${repobase#*\/}" #after
test ${app_replacements[${name,,}]+_} && name="${app_replacements[${name,,}]}" # check if a manual override exists
if [[ "${name}" == "ppsspp-nx2" ]]; then
	if [[ "${dev}" == "davidkalil10" ]]; then name="ppsspp-davidkalil"; fi
	if [[ "${dev}" == "XITRIX" ]]; then name="ppsspp-xitrix"; fi
fi
echo "dev: ${dev}"
echo "name: ${name}"

extension="${filename: -3}"
file="launcher.${extension}"
path="switch/${name,,}"
versionfile="${path}/${version}.txt"
destination="${path}/${name,,}.${extension}"
image="${path}/${name,,}.png"
converted_image="${path}/${name,,}-96x96.png"
raw_image="${path}/${name,,}.rgba"

category='MISSING'
description='MISSING'
information='MISSING	MISSING'

# test ${name_replacements[${dev}]+_} && dev="${name_replacements[${dev}]}" # check if a manual override exists
test ${info[${name,,}]+_} && information="${info[${name,,}]}" # check if a manual override exists

if [[ ! -f "${path}" ]]; then mkdir -p "${path}"; fi
if [[ ! -f "${versionfile}" ]]; then
    if [[ -f "${destination}" ]]; then rm "${destination}"; fi
    wget -q "${github}" -O "${destination}"
    echo "" > ${versionfile}
fi
if [[ -f "${destination}" ]]; then
	counter=$((${counter} + 1))
	counter_hex=$(printf "%x\n" ${counter})
	bytes=$(wc -c "${destination}" | cut -f1 -d' ')
	sha256sum=$(sha256sum "${destination}") && sha256sum=${sha256sum%% *}
	${nstool} --keyset "${prodkey}" --icon "${image}" "${destination}"
	magick "${image}" -resize 96x96 "${converted_image}"
	magick "${image}" -resize 96x96! -alpha on -depth 8 "rgba:${raw_image}"
	name_hex=$(printf '%s' "${name}" | od -An -tx1 | tr -d ' \n')
	name_raw=$(printf '%s' "${name_hex^^}"; (( $((48-${#name})) > 0 )) && printf '00%.0s' $(seq 1 $((48-${#name}))))
	name_escaped=$(printf '%s' "${name_raw}" | sed 's/../\\x&/g')
	printf "%b" "${name_escaped,,}" >> artwork.bin # append name
	cat "${raw_image}" >> "artwork.bin" # append artwork
	echo
	echo ${counter}
	echo ${counter_hex}
	echo "${name}"
	echo "${name_raw^^}"
	echo
else
	echo "a file failed to download ${github} stopping execution"; exit
fi
if [[ "${bytes}" == "0" ]]; then echo "download failed, check link and try again"; exit; fi

if [[ -f "${name,,}" ]]; then echo "error"; exit; fi
if [[ -f "${extension}" ]]; then echo "error"; exit; fi
if [[ -f "${version}" ]]; then echo "error"; exit; fi
if [[ -f "${repository}" ]]; then echo "error"; exit; fi
if [[ -f "${bytes}" ]]; then echo "error"; exit; fi
if [[ -f "${sha256sum}" ]]; then echo "error"; exit; fi
if [[ -f "${file}" ]]; then echo "error"; exit; fi
if [[ -f "${github}" ]]; then echo "error"; exit; fi

echo
#printf "my version:
printf "
app	${name,,}	${extension}	${version}	${information}
repository	${repository}
file	${bytes}	${sha256sum}	${file}
github	${github}"
printf "
app	${name,,}	${extension}	${version}	${information}
repository	${repository}
file	${bytes}	${sha256sum}	${file}
github	${github}" >> catalog-new.tsv
printf "
app	${name,,}	${extension}	${version}	${information}
repository	${repository}
file	${bytes}	${sha256sum}	${file}
github	${github}" >> catalog.tsv
#echo
#printf "original version:
#app	vacootube	iza	1.5.7	VacooTube	IZMYSH	Media	Watch YouTube on Switch 2 with a TV-style interface. Requires VacooTube on a Linux PC and an active IZ2S connection.
#repository	https://github.com/byizmysh/VacooTube
#file	509940	2291046770bc487b16b20704196de6bb961150c16209132268a7faf9a6cb39c2	launcher.iza
#github	https://github.com/byizmysh/VacooTube/releases/download/v1.5.7/vacootube-1.5.7.iza
#"

}

printf "IZSTORE3" > catalog-new.tsv
printf "IZSTORE2" > catalog.tsv
while IFS= read -r github; do
    execute
done < "urls.txt"
echo
printf '%s' "${counter_hex}" | xxd -r -p | dd of="artwork.bin" bs=1 seek="7" conv=notrunc # increment counter

printf "
i dont have a good way to automate iza stuff becauze of the extra izdata so just modify it manually down here"