prodkey="/home/mariomasta64/Desktop/prod.keys"
nstool="/home/mariomasta64/Desktop/nstool" # https://github.com/jakcron/nstool
img2raw="/home/mariomasta64/.cargo/bin/img2raw" # https://github.com/tomcrypto/img2raw
#imagemagick needed
printf "%b" '\x49\x5A\x41\x52\x54\x31\x0A\x00' > ./github/catalog/artwork.bin # (last byte will be replaced with entry counts)
counter=0 # fix off by one error in iz2s-cheese

# declare -A name_replacements

declare -A app_replacements
declare -A info
# name_replacements["byizmysh"]='IZMYSH'
# name_replacements["s8n"]='aveao'

app_replacements["previous-name"]='new-name' # how to use
app_replacements["nx2-brewrun"]='nx2-brerun'
app_replacements["nx2-brerun"]='nup-library'
app_replacements["dolphin-nx"]='dolphin'
app_replacements["vita3k-nx"]='vita3k-nx2'
app_replacements["switch2-gamevault"]='game-vault'
app_replacements["eden-switch2-poc"]='eden'
app_replacements["akira-ounce"]='akira'
app_replacements["sshd-switch2"]='sshd'
app_replacements["gamepad-media-center-aggregator"]='gmca'
app_replacements["green-nx_switch-2"]='green-nx'
app_replacements["gba-kaihen"]='mgba'
app_replacements["switchfin"]='switchfin-nx2'
app_replacements["bad-apple-switch"]='bad-apple'
app_replacements["openrct2-switch"]='openrct2'
app_replacements["abreloaded_nx2"]='abreloaded'
app_replacements["nces-switch2"]='nces'
app_replacements["ouncedonut"]='ounce-donut'
# app_replacements["ppsspp-nx2"]='ppsspp-davidkalil' # keep this commented out the logic is elsewhere
app_replacements["chocolate-doom-nx"]='chocolate-doom'
app_replacements["switch_internal_speakers_nro"]='internal-speakers'
app_replacements["melonds-switch2"]='melonds'
app_replacements["punktfunk-client-switch2"]='punktfunk'
app_replacements["supermariowar-oz"]='smw'
app_replacements["buttonbreakswitch2"]='buttonbreak-switch2'
app_replacements["netsurf-switch2"]='netsurf'
app_replacements["ounce-nxengine-evo"]='nxengine-evo'
app_replacements["scummvm-s2"]='scummvm'
app_replacements["sdbench-nx2"]='sdbench'
app_replacements["hozon-switch2"]='hozon'
app_replacements["kodi-ns2"]='kodi'
app_replacements["retroarch-s2"]='retroarch'
#
#
#
#
#
app_replacements["izpsx-emulator"]='izpsx'
app_replacements["izps2-emulator"]='izps2'
app_replacements["beatsaber-nsw"]='beatsaber'
app_replacements["miiports2"]='miiport'
app_replacements["ouncecake-kaihen-full"]='ouncecake'
app_replacements["kaicheat"]='kaicheat-manager'
app_replacements["ns2xpcsx-enhanced"]='ns2xpcsx'
app_replacements["ns2xn64-enhanced"]='ns2xn64'
app_replacements["pokopia-save-editor"]='pokoedit'
app_replacements["romm2nx-switch2"]='romm2nx'
app_replacements["localsend-nx"]='localsend'
app_replacements["steamgrator-switch"]='steamgrator'

#version_replacements["yataidon"]='2026.11.21.203445'
#version_replacements["reset-launch-version"]='2026.11.21.212918'

info["vacootube"]='VacooTube	IZMYSH	Media	Watch YouTube on Switch 2 with a TV-style interface. Requires VacooTube on a Linux PC and an active IZ2S connection.'
info["blitbun"]='BlitBun	IZMYSH	Tools	Stream PC video and audio to Switch 2. Requires BlitBun on a Linux PC and an active IZ2S connection.'
info["iz2s-cheese"]='IZ2S Cheese	IZMYSH	Tools	Browse and install Switch 2 homebrew.'
info["izpsx"]='IZPSX	IZMYSH	Emulators	Play your PlayStation games on Switch 2. Requires IZ2S and your own BIOS and game files.'
info["izps2"]='IZPS2 emulator	IZMYSH / PCSX2 contributors	Emulators	PlayStation 2 emulator for Switch 2 on IZ2S. Add your own PS2 BIOS and games. Supports ISO and CHD, virtual memory cards and save states.'
info["nup-library"]='NX2 BreRun	IZMYSH / nx2-relink contributors	Emulators	Browse and launch compatible Nintendo Switch 2 game backups in NUP format from the SD card. Use dumps of games you own.'
info["iztwins2"]='IZtwiNS2	IZMYSH	Media	Twitch client for Switch 2. Browse live streams, videos and clips with controller or touch navigation. Includes quality selection, subtitles and live chat.'
info["izdoom"]='IZDOOM	IZMYSH	Games	Play all nine maps of the original DOOM shareware episode with sound effects and OPL music. Cheese installs the standalone NRO on IZ2S and kaiHEN. The repository also offers an IZA package for the IZ2S desktop App library.'
info["cemu-nx"]='Cemu (NaGaa95)	NaGaa95	Emulators	Wii U emulator maintained by NaGaa95. This is the native Switch 2 build. Supply your own Wii U games.'
info["dolphin"]='Dolphin	NaGaa95 / Dolphin team	Emulators	GameCube and Wii emulator for Switch 2 with Vulkan, OpenGL, Drako3D and GameShare. Supports Joy-Con mouse input. Supply your own games.'
info["vita3k-nx2"]='Vita3K-nx2	NaGaa95 / Vita3K contributors	Emulators	PlayStation Vita emulator for Switch 2 with Vulkan and GameShare. Use full application memory and supply your own firmware, fonts, games and licenses.'
info["gmca"]='GMCA	thcolin	Media	Gamepad Media Center Aggregator. Browse and play media with a controller. The Switch 2 build is in beta.'
info["chromium-nx"]='Chromium NX (Switch 2)	shodowlo	Tools	Chromium browser for Switch 2 under kaiHEN. The first launch downloads a Chromium image of about 411 MiB. If it fails to start after installing through Cheese, use the manual path /switch/chromium-nx/chromium-nx2.nro.'
info["yataidon"]='YataiDON	Yonokid	Games	Taiko-style rhythm game and TJA chart player. Supply your own songs and charts.'
info["blacklist-tool"]='blacklist-tool	s8n	Tools	System utility to inspect or modify the Switch 2 FunctionBlackList. Write operations persist across reboots and may affect Nintendo service access. Follow the upstream instructions. This is the latest release with a published Switch 2 NRO.'
info["game-vault"]='Game Vault	flex36ty / Game Vault contributors	Tools	Game and save backup, restore and file transfer utility for Switch 2. Requires the separately installed compatible kaiHEN fsipc-v1 runtime and SD helpers. This download updates only the app; follow the upstream runtime guide. Full backup/restore verification is still pending upstream.'
info["cheeky-nands"]='Cheeky NANDs	s8n	Tools	Back up storage partitions from your Switch 2. Check the upstream guide for storage requirements and supported backup destinations.'
info["nx-torrent-player"]='NX Torrent Player	shodowlo	Media	Native media player for Switch 2 with Stremio-style streaming features. This entry uses the dedicated NX2 binary; an internet connection and upstream setup may be required.'
info["n-launcher"]='N Launcher	davidkalil10	Tools	Prepare and launch your own Switch 2 game backups in NUP format. Switch 1 backup support is experimental. Requires a compatible kaiHEN runtime and the setup described by the developer.'
info["kaidump"]='KaiDump	BlafKing	Tools	Export your installed games, updates, DLC, ExeFS and RomFS to SD, FTP or USB. Requires kaiHEN 20261117b or newer and sufficient storage. Experimental; read the repository requirements before use.'
info["brewstore"]='Brewstore	HerXayah	Tools	Homebrew catalog and downloader for Switch 2. Requires the upstream hbmenu/brewloader setup. This download installs brewstore.nro only; follow the repository instructions for the remaining setup.'
info["cemu-nx2"]="Cemu-NX2 (TheAJLive)	TheAJLive / Cemu team	Emulators	Wii U emulator for Switch 2. This is TheAJLive's fork. The NaGaa95 build is listed separately as Cemu (NaGaa95)."
info["sw2nes"]='SW2NES	Rodpad	Emulators	Play your local NES and Famicom games on Switch 2. Includes save states and on-screen playback settings.'
info["ppsspp-xitrix"]="PPSSPP (XITRIX GameShare)	XITRIX / PPSSPP contributors	Emulators	Separate PPSSPP port for Switch 2 under kaiHEN. Includes experimental GameShare for local multiplayer with a second, unmodified Switch. Supply your own PSP games; see upstream for supported GameShare setup. This is distinct from davidkalil10's fork."
info["sw2transfer"]='SW2Transfer	Rodpad	Tools	Multi-connection file transfer and file management server for Switch 2. Use the upstream sw2xfer.py client on your PC; see the repository for setup.'
info["eden"]='Eden (Switch 2 PoC)	Olmectron / Eden contributors	Emulators	Experimental Switch 1 emulator running on Switch 2 under kaiHEN. Supply your own games and keys in /switch/eden/.local/share/eden/keys/. Expect crashes, stutter and missing graphics; one player, no touch or guest networking. No games, keys or firmware are included.'
info["kaizhar"]='Kaizhar	wowilookgood / Azahar team	Emulators	Unofficial Azahar 3DS emulator for Switch 2 with Vulkan, JIT and several screen layouts. Put your own decrypted games in /switch/Kaizhar/roms. First launches compile shaders; encrypted CIA files are refused.'
info["super-moonlight-nx2"]='Super Moonlight NX2	davidkalil10 / Azkali	Media	Stream PC games from Sunshine over LAN or the built-in Tailscale tunnel. Requires a Sunshine host and kaiHEN 20261114c or newer. Select H.264 in Settings before streaming; the release notes report an AV1 startup issue.'
info["akira"]='Akira	Chiaki-ng contributors	Media	Stream from your own PlayStation over Remote Play.'
info["checkpoint"]='Checkpoint	FlagBrew / wowilookgood	Tools	Back up and restore game saves from a console interface.'
info["ouncemtp"]='OunceMTP	venustrikes	Tools	USB MTP file transfer between a PC and the Switch 2 SD card. Connect a USB data cable and use an MTP-capable file manager on the PC. No network connection is required.'
info["reset-launch-version"]='Reset Launch Version	cainan-c	Tools	View the recorded launch version of installed titles and reset it for a selected title.'
info["sw2ps2"]='SW2PS2	Rodpad / OunceSX2 contributors	Emulators	Early PlayStation 2 emulator for Switch 2 under kaiHEN, based on OunceSX2. Supply your own BIOS in /bios/ps2 and game dumps in /roms/ps2, or configure other folders. Includes per-game settings, save states and experimental Multitap support.'
info["jksv-ns2"]='JKSV-NS2	Aster145 / J-D-K (JK)	Tools	Save manager port for Switch 2 under kaiHEN. Back up and restore saves; backups are stored in /JKSV/. Close games before restoring. The interface defaults to Simplified Chinese; English and Japanese are available in Settings after restarting.'
info["kaitube"]='KaiTube	Sank-kab	Media	Experimental native YouTube client for Switch 2.'
info["kaiplayer"]='KaiPlayer	mizuiroame	Media	Play music from your SD card, SMB or WebDAV folders, or a Navidrome/Subsonic server. Includes playlists, an equalizer, lyrics and support for FLAC, ALAC, Opus and DSD.'
info["toronja"]='Toronja (Switch 2)	Olmectron / Azahar and Dekopon contributors	Emulators	Nintendo 3DS emulator fork with Switch 2 rendering improvements and experimental GameShare. Uses the dedicated Switch 2 build; provide your own game dumps. On first launch it can rename /switch/dekopon to /switch/toronja and move existing data; back up that folder if keeping both apps.'
info["kaivideo"]='KaiVideo	mizuiroame	Media	Play videos from the SD card, network folders or your own Jellyfin, Emby or Plex server. Supports hardware decoding, subtitles, offline downloads, Live TV and Jellyfin DVR.'
info["moader"]='Moader	H644b	Tools	Mod manager with console and browser interfaces. Requires a compatible Moader resident backend and matched patched HEN, installed separately. This download installs the console app only; follow the repository installation guide.'
info["dekopon"]='Dekopon for Switch 2	Olmectron / Dekopon contributors	Emulators	Nintendo 3DS emulator, using the Switch 2 port by Olmectron. Supply your own games. Shader caches rebuild after updating; asynchronous shader compilation is experimental.'
info["sshd"]='sshd for Switch 2	shubshub	Tools	SSH and SFTP server for Switch 2 under kaiHEN. Uses public-key authentication. Add your public key to authorized_keys in /switch/sshd/ before connecting.'
info["nxgallery"]='NXGallery	iUltimateLP / wowilookgood	Media	View console captures and transfer them to a browser over your local network.'
info["ouncecord"]="OunceCord	nyathea	Media	Experimental third-party Discord client for Switch 2 under kaiHEN. Supports sign-in with 2FA, messages, reactions and console capture sharing. Requires a Discord account and network access. Upstream warns that third-party clients conflict with Discord's terms and may put accounts at risk."
info["nhse"]='NHSE	sh00kapic / NHSE contributors	Tools	Animal Crossing: New Horizons save editor for Switch 2. Close the game before editing; saves are backed up when opened and written when you confirm Save. Includes console and SD save editing; some desktop features are unavailable.'
info["90dns-tester"]='90DNS Tester	souldbminerr / 90DNS Tester contributors	Tools	Run DNS checks on Switch 2 to inspect Nintendo domain blocking. Displays test results; it does not change your console network settings.'
info["green-nx"]='Green-NX	davidkalil10 / atjike	Media	Cloud gaming client for Switch 2. Requires a compatible account and internet connection.'
info["mgba"]='mGBA	jackspence7 / mGBA team	Emulators	Native mGBA port for Switch 2 homebrew. Play your own GBA games with sound, save states and screen modes. GB/GBC support is present but was not tested by the port author.'
info["pksm"]='PKSM	FlagBrew / wowilookgood	Tools	Manage compatible Pokemon game saves and organize local collections.'
info["switchfin-nx2"]='Switchfin NX2	Lucaspec72 / Switchfin contributors	Media	Native Jellyfin client using the Switch 2 port by Lucaspec72. Requires access to your Jellyfin server. This is the dedicated Switch 2 build.'
info["bad-apple"]='Bad Apple!	souldbminerr	Media	Bad Apple audiovisual demo, using the dedicated Ounce build for Switch 2. This is the Switch 2 release, not the separate Switch 1 binary.'
info["kailocale"]='KaiLocale	thedavidweng	Tools	Change the Switch 2 system language from homebrew. Lists languages reported by the console and works offline. Tested upstream on firmware 23.0.1 with kaiHEN.'
info["kaireader"]='KaiReader	mizuiroame	Media	Read DRM-free EPUB, PDF and comics from the SD card, network folders or an OPDS book server. Also supports RSS and Atom feeds.'
info["openrct2"]='OpenRCT2	souldbminerr / OpenRCT2 team	Games	Switch 2 port of OpenRCT2 with mouse and gamepad controls. Requires your own RollerCoaster Tycoon data in /switch/openrct2/rct2/ (or rct1/ for RCT1). The download contains the engine, not the original game.'
info["ouncesx2"]='OunceSX2	nyathea / ARMSX2 contributors	Emulators	PlayStation 2 emulator for Switch 2 under kaiHEN, based on ARMSX2 and PCSX2. Supply your own BIOS and game dumps. This is the OunceSX2 release from nyathea.'
info["stremnx2"]='StremNX2	davidkalil10 / denpingus	Media	Unofficial Stremio client using the dedicated Switch 2 build. Requires your own configured add-ons and network access. Launch with full application memory; see the repository for setup.'
info["switch2homebrew-store"]='Switch2Homebrew Store	coldbreathAI	Tools	Browse and install homebrew from the Switch2Homebrew.com catalog directly on Switch 2.'
info["switch2now"]='Switch2NOW	davidkalil10 / Blade-Punisher	Media	Native GeForce NOW client for Switch 2. Requires a GeForce NOW account, a supported region and an internet connection. Uses the dedicated Switch 2 build.'
info["abreloaded"]='Angry Birds Reloaded wrapper	githubuser77777 / aks796	Games	Native Android compatibility wrapper for Angry Birds Reloaded 2.2.16218. Requires your own APK libraries, assets and cursor images in /switch/abreloaded, plus kaiHEN ldr:ro support. This download installs only the wrapper; follow the repository setup guide.'
info["nces"]='Nic Cage Eats Stuff	PennyLoafer / Cart1416	Games	Switch 2 port of Nic Cage Eats Stuff. A small arcade homebrew game published as a standalone NRO.'
info["ppsspp-xitrix"]="PPSSPP (XITRIX GameShare)	XITRIX / PPSSPP contributors	Emulators	Separate PPSSPP port for Switch 2 under kaiHEN. Includes experimental GameShare for local multiplayer with a second, unmodified Switch. Supply your own PSP games; see upstream for supported GameShare setup. This is distinct from davidkalil10's fork."
info["ounce-donut"]='Ounce Donut	Rix565	Games	A small animated ASCII donut demo for Switch 2.'
info["ppsspp-davidkalil"]="PPSSPP (davidkalil10)	davidkalil10 / PPSSPP contributors	Emulators	PSP emulator port for Switch 2 with Vulkan and kaiHEN JIT. Supply your own games and launch with full application memory. This is davidkalil10's fork; the separate XITRIX fork adds experimental GameShare. Optional frame generation needs your own Lossless.dll."
info["sw2snes"]='SW2SNES	Rodpad / Snes9x contributors	Emulators	SNES emulator for Switch 2 based on Snes9x. Includes save states, rewind, shaders and a cover grid. Supply your own games in /roms/snes or choose another folder in Settings.'
info["switch2iptv"]='Switch2 IPTV	davidkalil10	Media	Watch TV from your own M3U playlists or Xtream Codes service. Supports program guides, favourites and playback history. The interface is in Portuguese.'
info["chocolate-doom"]='Chocolate Doom	kurumuz / Chocolate Doom contributors	Games	Play classic Doom with the Chocolate Doom engine on Switch 2. Put your own Doom IWAD and the configuration files from the release next to the installed NRO.'
info["internal-speakers"]='Force Internal Speakers	souldbminerr / paulocode	Tools	Route sound to the built-in speakers while the console is docked.'
info["kairadio"]='KaiRadio	mizuiroame	Media	Listen to internet radio and podcasts on Switch 2 under kaiHEN. Browse stations by country or genre, search by name and save favourites. Requires an internet connection.'
info["melonds-nx2"]='melonDS-NX2	Clutch0011 / melonDS contributors	Emulators	Beta Nintendo DS emulator for Switch 2. Uses FreeBIOS by default and can also use your own BIOS and firmware. Supply your own DS games.'
info["pkforge-animated"]='PKForge (Animated)	sh00kapic	Tools	Offline Pokemon save editor with animated sprites and portraits. Use exported save copies and keep backups of the originals.'
info["pkforge"]='PKForge (Switch 2)	sh00kapic / PKForge contributors	Tools	Offline Pokemon save editor for Switch 2. Place exported save copies in /switch/PKForge/saves/ and export edits to /switch/PKForge/exports/. Optional portraits and local Mystery Gift catalogs are configured separately; editing works without them. Keep backups of your original saves.'
info["ounsu"]='ounsu!	NoelleTGS	Games	Experimental osu! lazer port for Switch 2. Beatmaps and settings are stored in /switch/ounsu/osu/.'
info["devilutionx"]='DevilutionX	Cerebral-Context / DevilutionX contributors	Games	Switch 2 port of the DevilutionX engine. Requires kaiHEN and game data from your own Diablo installation. Put DIABDAT.MPQ next to the installed NRO.'
info["melonds"]='melonDS (ac1dburnz)	ac1dburnz	Emulators	Experimental Nintendo DS emulator with an interpreter core. Includes the ROM database and open-source BIOS replacements. Supply your own games.'
info["pkforge-animated"]='PKForge (Animated)	sh00kapic	Tools	Offline Pokemon save editor with animated sprites and portraits. Use exported save copies and keep backups of the originals.'
info["pkforge"]='PKForge (Switch 2)	sh00kapic / PKForge contributors	Tools	Offline Pokemon save editor for Switch 2. Place exported save copies in /switch/PKForge/saves/ and export edits to /switch/PKForge/exports/. Optional portraits and local Mystery Gift catalogs are configured separately; editing works without them. Keep backups of your original saves.'
info["uzdoom-nx2"]='UZDoom NX2	DidierSardine	Games	Experimental Doom source port with a profile and mod launcher. Includes Freedoom Phase 1 and Phase 2.'
info["wiliwili-plus"]='wiliwili-plus	thedavidweng / wiliwili contributors	Media	Bilibili video client for Switch 2 with danmaku, playback settings and multiple CDN options. Requires kaiHEN and an internet connection.'
info["buttonbreak-switch2"]='Button Break	StrongEnough295	Games	Switch 2 port of Button Break, a short homebrew game about pressing the right buttons.'
info["kaicards"]='KaiCards	mizuiroame	Tools	Study your own Anki deck exports on Switch 2. Supports FSRS and SM-2 scheduling, cloze cards, images and audio.'
info["netsurf"]='NetSurf	davidkalil10 / NetSurf contributors	Tools	NetSurf web browser port for Switch 2. Includes JavaScript and audio support. The developer recommends launching it in title mode for full memory.'
info["nxengine-evo"]='NXEngine-evo (Switch 2)	ya-v-ia / NXEngine-evo contributors	Games	Switch 2 port of the open-source NXEngine-evo engine for Cave Story. This entry uses the Ounce build. Follow the repository for game resources and controls; user data is stored relative to the NRO location.'
info["scummvm"]='ScummVM-S2	Netfreak25	Emulators	Prerelease with the default engine set and Joy-Con 2 mouse support. Supply your own adventure game files.'
info["sdbench"]='SD Bench	OverkillLabs3	Tools	Measure read and write performance on your Switch 2 microSD card.'
info["punktfunk"]='PunktFunk	d0vere / punktfunk contributors	Media	Stream PC games to Switch 2 over your home network. Requires the punktfunk host on your PC, kaiHEN and full application memory. Handheld mode is recommended by the port author; pair with the PIN shown by your host.'
info["srb2-ounce"]='Sonic Robo Blast 2	misshexa66	Games	3D Sonic fan game for Switch 2. Includes the game data and character models.'
info["smw"]='Super Mario War	HunterMario	Games	Multiplayer platform battle game. Includes game data, maps and music.'
#
#
# ADD AFTER HERE
#
#
info["beatsaber"]='Beat Saber	RobinVRL	Games	Beatsaber port for the Nintendo Switch & Nintendo Switch 2. Needs your own Beat Saber Quest 1.40.8 APK and main.1716.com.beatgames.beatsaber.obb, staged into sdmc:/switch/beat-saber-1408/ with prepare-sd.ps1 (use -IncludeMods for MultiplayerCore/BeatTogether).'
info["local-update-tool"]='Local Update Tool	AlexTech01	Tools	Homebrew tool for modded Switch 2s running kaiHEN to allow installing game updates from other consoles through "Match Version With Local Users" that would normally be rejected.'
info["seedswap"]='SeedSwap	Hinoaaaaaf212	Tools	Play your Switch 1 games on a Switch 2. SeedSwap runs them in place of Seedsow Lullaby or another game you have installed, or puts them on the HOME menu with their own icon. SeedSwap can brick your console. Nintendo can ban your console for putting games on the HOME menu.'
info["ns2-fwftp"]="NS2 Firmware FTP	Onijuiku_	Tools	A kaiHEN homebrew app (NRO) that serves your Switch 2's installed system firmware (every system program and system data title) over read-only FTP on port 1337, so you can copy it to a PC. Nothing is written to the SD card except sdmc:/switch/ns2-fwftp/log.txt."
info["miiport"]='MiiPort	 Arian Kordi	Tools	A Nintendo Switch homebrew for importing and exporting Miis. Supports Miis placed in sd:/MiiPort/Miis/ in the following formats: jpeg (requires mii qr key), charinfo (can be .bin), nfif (can be .dat), coredata, or storedata, see repo for more info.'
info["ouncecake"]='OunceCake-KaiHen	 Yetoo123	Tools	OunceCake kaiHEN fork: dump base / updates / DLC / DLC-updates of installed titles. This fork adds an experimental kaiHEN NRO (kaihen/). Use it cautiously and at your own risk. See repo for more info.'
info["hozon"]='Hozon - Switch 2 Save Sync	 TheOcarinaGuy	Tools	Hozon keeps a folder of save data in sync between a jailbroken Switch 2 and a PC. The console mounts its saves the way JKSV does and talks HTTP to a small server on the PC; that server exposes the folder you pick, so whatever you already use to move files between your machines.'
info["kaibench"]='KaiBench	 thedavidweng	Tools	KaiBench is a performance benchmark and hardware diagnostics NRO for Nintendo Switch 2 consoles. It measures CPU, memory, and Vulkan (OunceVK) GPU subsystems with a Horizon-styled interface, and persists every run as an atomic JSON v1 report for local history and A/B comparison.'
info["kaiphotos"]="KaiPhotos	 mizuiroame	Media	Photo viewer for Switch 2 under kaiHEN: photos from the SD card, the console's captures and a network folder (SMB, WebDAV, Nextcloud), by date, album and folder. Read only. Configuration is stored next to the application."
info["kaicanvas"]='KaiCanvas	 mizuiroame	Tools	Notes and drawing for Switch 2 under kaiHEN: notebooks with brushes, layers, text, shapes, symmetry and pixel art, by finger, sticks or a Joy-Con 2 as a mouse. Exports PNG and PDF. Configuration is stored next to the application.'
info["kaijam"]='KaiJam	 mizuiroame	Media	Metronome, practice tools and reference tones for musicians on Switch 2 under kaiHEN, with a speed trainer, polyrhythms and saved setups. The microphone tuner is a work in progress. Configuration is stored next to the application.'
info["kaijisho"]='KaiJisho	 mizuiroame	Tools	Offline Japanese dictionary for Switch 2 under kaiHEN: JMdict, kanji by handwriting, JLPT levels and example sentences. The dictionary (26 MB) downloads from the app on first launch; configuration and data are stored next to the application.'
info["firefox-ounce"]="Firefox	 shodowlo	Tools	The Firefox web browser as a homebrew app for the Nintendo Switch 2. The Linux kernel runs as a library (LKL), and on it runs Debian's arm64 Firefox ESR, drawing with the console's GPU. This is experimental software."
info["hpak"]="hpak	 Souldbminer	Tools	A Horizon OS package manager with a clean console-first interface. Mouse mode, touch and various other functions are supported. The ability to use different repos for packages. Packages can depend upon others, even from different repos. View data and gameplay of apps and games."
info["kodi"]='Kodi	 ignotusbucius	Media	Kodi 21.3 "Omega" as a native Switch 2 homebrew app, launched from hbmenu under kaiHEN. Hardware video decoding, 4K HDR10 and AV1, USB drives with hot-plug, Python add-ons and skins, docked and handheld. Note: Install is slow due to large amount of files.'
info["retroarch"]='RetroArch	 NerdsMcGee	Emulators	RetroArch port for Nintendo Switch 2 (libounce). Note: Install is slow due to large amount of files.'
info["seedsow-save-updater"]="Seedsow Save Injector	 Shinygati	Tools	A Switch 2 homebrew (NRO) that installs and updates the Seedsow Lullaby exploit save for the Artemis launcher. It writes the launcher files directly into an existing game save and pulls the latest Lua modules over the internet, so there's no copying files by hand."
info["ounce-avatar-tool"]='Ounce Avatar Tool	 0400c3f00006e000	Tools	Simple tool to change the avatar of a profile on your Switch 2 to a JPG from your SD card. Place a 512x512 JPG in sdmc:/avatars. Launch the tool, select your image and then the profile you would like to apply the image to.'
info["ns2xusbdirect"]='NS2xUSBDirect	 blueshockz47	Tools	Copy files between your computer and your Nintendo Switch 2 microSD Express card over USB. NS2xUSBDirect runs in kaiHEN and exposes the SD card as an SD-only MTP portable device. No Wi-Fi, FTP, or companion PC app is needed.'
info["milkytrackernx2"]='MilkyTrackerNX2	 Lucaspec72	Tools	Unofficial Nintendo Switch 2 port of MilkyTrackerNX, the Switch port of MilkyTracker. Ported by Lucaspec72 on top of the original MilkyTracker by Peter "pailes" Barth and the MilkyTracker contributors, and the original Switch port by p-sam (retronx-team/MilkyTrackerNX).'
info["kirikiroid2-nx2"]='Kirikiroid2-NX	 pdapandapda	Media	Kirikiroid2 for Nintendo Switch - the first port of Kirikiroid2 (KiriKiri2/krkr visual novel player) to Switch homebrew.'
info["kaicheat-manager"]='KaiCheat	 pdapandapda	Tools	Atmosphère-format cheats for Switch 1 games on a Switch 2 running kaiHEN, with an in-game menu to turn them on and off, and button-combo hotkeys. KaiCheat Manager, an hbmenu app, installs KaiCheat and cheat files for your games and downloads cheats for them.'
info["kaihen-updater"]='KaiHEN Updater	 Malev0	Tools	Updates or reloads kaiHEN on Switch 2 without restarting the console. Requires Kaihen with hot reload support [Supported since ~the start of december 2026].'
info["jinki-save-updater"]="Jinki Save Injector	 Shinygati/MarioMasta64	Tools	A Switch 2 homebrew (NRO) that installs and updates the Jinki Resurrection exploit save for the Artemis launcher. It writes the launcher files directly into an existing game save and pulls the latest Lua modules over the internet, so there's no copying files by hand."
info["game-key-card-placeholder-installer"]="Game-Key Card Placeholder Installer	 Kupie	Tools	Registers an inserted game-key card's real Application key as a HOME menu placeholder so a cart-aware Local Update Tool can receive its update. The blank icon is expected; no base-game content is installed. Tested with Pokopia. This fork supports Game-Key Cards and Multi-Title Cards."
info["local-update-tool-gkc"]='Local Update Tool (GKC Support Fork)	 Kupie	Tools	Homebrew tool for modded Switch 2s running kaiHEN to allow installing game updates from other consoles through "Match Version With Local Users" that would normally be rejected. This fork supports Game-Key Cards and Multi-Title Cards.'
info["civ-autoloader"]='Civ-Autoloader	 SeanHeuc	Tools	Fully automatic Civ VII autoloader for Switch 2: one-time save install, then Load Game boots kaiHEN.'
info["kaivesper"]='KaiVesper	 Sank-kab	Tools	Native Switch 2 hbmenu app (kaivesper.nro) for patched kaiHEN - zero-reboot Hot-Swap, Console Host scanner, Save Isolation & Switch 1/2 ExeFS/RomFS.'
info["sw2tide"]='SW2Tide	 Rodpad	Media	A native unofficial TIDAL music player for Nintendo Switch 2 homebrew. No browser and no Widevine. Sign in with a QR code and stream lossless FLAC with your Tidal account.'
info["ns2xpcsx"]='NS2xPCSX-Enhanced	 blueshockz47	Emulators	A PlayStation (PS1) emulator for Nintendo Switch 2, powered by PCSX ReARMed. Designed for a clean, controller-friendly experience with local and NAS game libraries.'
info["ns2xsnes9x"]='NS2xSNES9x	 blueshockz47	Emulators	A Super Nintendo emulator for Nintendo Switch 2, powered by Snes9x. Runs from hbmenu under kaiHEN.'
info["ns2xn64"]='NS2xN64-Enhanced	 blueshockz47	Emulators	NS2xN64-Enhanced combines two Nintendo 64 emulator cores in one native Switch 2 homebrew app, featuring a GBX-style Liquid Glass game library, configurable graphics and audio, offline cheats, save states and local network storage support.'
info["pokoedit"]='PokoEdit	 mow20	Tools	PokoEdit is a native save editor for Pokémon Pokopia on Nintendo Switch 2. It runs as an NRO from hbmenu (libnx/libounce + SDL2) and edits the save directly on the microSD card. It is inspired by PokoHex and PKForge.'
info["ns2xzilla"]='NS2xZilla	 blueshockz47	Tools	NS2xZilla is an independent evolution of OunceShell, designed for convenient SD card management directly on your Switch 2 and reliable local file transfers from a computer or phone. It combines a touch-friendly interface, flexible screen orientation and an integrated FTP server, USBDirect and SMB network storage access in one homebrew application.'
info["chiral-ftp"]='Chiral-FTP	 Herbrax	Tools	File manager & FTP Toolbox for Android, Windows, MacOS, Linux and Jailbroken PS5s & Nintendo Switch & Switch 2.'
info["ns2-lang-tool"]='NS2 Language Tool	 SeanHeuc	Tools	Switch 2 system language and region tool. After changing the language, most system UI will not be applied. But new games and system applets will use the new language. On JP-only consoles a restart resets the system language to Japanese while the region stays.'
info["romm2nx"]='romM2NX	porkchopkilla	Tools	A native RomM client for the jailbroken Nintendo Switch 2 (kaiHEN / Ounce homebrew). Browse your self-hosted RomM library on the console, download games straight to the SD card, and hand them off to your emulators from one place.'
info["nx2-flow"]="NX2-Flow	Olmectron	Tools	A WiiFlow-like shelf and loader that runs Switch 2 games straight from NUP files (homebrew, experimental). Requires SeanHuac's version of Kaihen. You can use hen-switcher to download SeanHeuc's Kaihen."
info["hen-switcher"]='hen-switcher	Muse feat.Garnet	Tools	hen-switcher switches kaiHEN profiles (official kaiHEN / SeanHeuc fork / okaihen / nx2-flow modified HEN) on Switch 2, manages plugins, and can download HEN builds from GitHub into stored profiles.'
info["nx2pc"]='NX2PC	EreCore	Tools	NX2PC is a homebrew application. It runs a complete Linux® environment on the console itself, with a desktop, a web browser, a terminal and a package manager. Nothing is streamed, the system software stays as it is, and the microSD card needs no extra partition. BIG DOWNLOAD ~1.5GB.'
info["ouncetube"]="OunceTube	nyathea	Media	A YouTube TV client for a Switch 2 using kaiHEN. It runs YouTube's official Cobalt 25 LTS (libcobalt.so, Evergreen arm64) as homebrew, with a loader and a Starboard 15 port. Not made or endorsed by Google or Nintendo."
info["localsend"]='LocalSend	JohnUzoka	Tools	A native Switch homebrew app that speaks the LocalSend protocol v2.2, so a Switch can swap files and text messages with the LocalSend apps on phones and computers.'
info["lunanx"]='LunaNX	kazar-root	Tools	Play your Amazon Luna library directly on a homebrew-enabled Nintendo Switch and Switch 2, with no PC streaming host required. Browse your games, sign in with an Amazon code and start playing with Joy-Con, a Pro Controller or the console in handheld mode.'
info["parsec-direct"]='Parsec Direct	acronmd	Tools	Stream from a PC running Parsec directly to Nintendo Switch 2. Browse your computers and friends’ available computers, sign in with 2FA, and play with controller input or Joy-Con 2 mouse mode. Includes hardware H.264 playback, stereo audio, fit and integer scaling, and adjustable fixed or adaptive bitrate.'
info["vanilla-nx2"]='Vanilla-NX2	JULEKYO	Tools	Use your Nintendo Switch 2 as a Wii U GamePad. Vanilla-NX2 is an unofficial port of Vanilla with Cemu and experimental Wii U LAN support.'
info["flashnx2"]='FlashNX2	Lucaspec72	Tools	Homebrew Flash player for Nintendo Switch 2. Play your .swf games from the SD card. Powered by Ruffle.'
info["allthatiskepttherenx2"]='All That Is Kept There	CriticalThinkingHorizon	Tools	A strictly read-only Switch 2 telemetry, crash report, play history, news/BCAT, and factory calibration inspector, dumper, and PC visualizer. Read-Only by Design: It never writes, deletes, clears, or modifies anything.'
info["winampnx2"]='WinampNX2	amariscalc	Media	A classic Winamp-style local music player for Nintendo Switch 2 with lossless decoding and SD card playback.'
info["ouncefin"]='Switchfin	souldbminerr	Media	Switchfin is third-party PC player for Jellyfin that provides a native user interface to browse and play movies and series.'
info["nx2-stremio"]='Stremio for Switch 2	capibawa	Media	The official Stremio app for Android TV, running natively on a Switch 2 with kaiHEN. This is an unofficial port, not made or supported by Stremio.'
info["ouncetv"]='OunceTV	JMUtechnologies	Media	OunceTV is for people with large IPTV libraries. Browse live groups, check the programme guide, pick up a series and see when an import hits a limit. Bring your own M3U playlist or Xtream account. No channels, subscriptions or account details are included.'
info["romm2nx"]='romM2NX	porkchopkilla	Tools	Browse your self-hosted RomM library on the console, download games straight to the SD card, hand them off to your emulators, and keep your saves in sync with your server, all from one place.'
info["sw2-nro-forwarder"]='SW2 NRO Forwarder	ImDella	Tools	Build and verify unencrypted Switch 2 (04...) custom .nsp forwarders for any .nro homebrew app directly on your console. Requires: kaiHEN 20261201.1+, SeedSwap v1.5.0+, sd:/switch/prod.keys, At least one installed Switch 2 (04...) game or demo added as a donor host in SeedSwap.'
info["steamgrator"]='Steamgrator-Switch	marcussacana	Tools	A Steam client for Nintendo Switch 2 with homebrew: QR code sign-in, library, game downloads, achievements and cloud saves.'
info["ouncecontrol"]='OunceControl	rushinzz	Tools	Use PlayStation, Xbox, Steam, Stadia, 8BitDo, and other USB or Bluetooth controllers on Nintendo Switch 2 running the latest kaiHEN release. Connect up to 4 controllers at once (mix and match wired USB, 2.4 GHz dongles, and Bluetooth) with motion controls, button remapping, per-controller profiles.'
info["kaidumpz"]='KaiDumpZ	rushinz	Tools	Fork of KaiDump that contains many bug fixes and also fixes dumping things like Switch 2 Edition games.'

# Make Sure Entries Are 3 Or Less Rows Where Possible




###### MY ADDITIONS #######
info["sphaira"]='Sphaira	NaGaa95	Tools	A homebrew menu for the Nintendo Switch.'


execute() {
echo .
echo .
echo .
echo .
echo .
echo .
izdataincluded=0
if [[ "${github:0:1}" == "$" ]]; then
	izdataincluded=1
	echo "izdata"
	echo "${github}"
	github="${github:1}"
	izdataurl="${github%@*}" #before
	echo "izdataurl: ${izdataurl}"
	izdatapath="${github#*@}" #after
	echo "izdatapath: ${izdatapath}"
	izdatagithub="${izdataurl%\/*}/${izdatapath}"
	github="${izdataurl}"
	echo "${izdatagithub}"
fi
zipcheck=0
if [[ "${github:0:1}" == "!" ]]; then
	echo "zip"
	echo "${github}"
	github="${github:1}"
	zipurl="${github%@*}" #before
	echo "zipurl: ${zipurl}"
	zippath="${github#*@}" #after
	echo "zippath: ${zippath}"
	github="${zipurl}"
	zipurl="${zipurl%\%*}" #before
	zippathoriginal="${zippath}"
	zippath="${zippath%\%*}" #before
	zipcheck=1
fi
echo "github: ${github}"
if [[ "${github}" == *"github.com"* ]]; then domain="github"; fi
if [[ "${github}" == *"gitlab.com"* ]]; then domain="gitlab"; fi

repository="${github%\/releases*}" #before
repository="${repository%\/-\/releases*}" #before # gitlab support
repository="${repository%\/-*}" #before # gitlab support
echo "${repository}"
end="${github//${repository}\/releases\/download\//}"
end="${end//${repository}\/-\/releases\//}" # gitlab support
echo "end: ${end}"
echo "${end}"
version="${end%\/*}" #before
version="${version%\/*}" #before
if [[ "${version:0:1}" == "v" ]]; then version="${version:1}"; fi
if [[ "${version}" == "latest" ]]; then forceupdate=1; fi
forceupdate=0; if [[ "${version}" == "latest" ]]; then forceupdate=1; fi
filename="${end#*\/}" #after
filenameoriginal="${filename}"
filename="${filename%\%*}" #before
github="${github%\%*}" #before
forcefile=0
	echo
	echo
	echo "${zippath}"
	echo
	echo
echo
if [[ "${zipcheck}" == "1" ]]; then
	if [[ "${zippathoriginal}" == *'%'* ]]; then
		forcefile=1
		v4file="${zippathoriginal#*\%}" #after
	else
		v4file="launcher.${zippath: -3}"
	fi
else
	if [[ "${filenameoriginal}" == *'%'* ]]; then
		forcefile=1
		v4file="${filenameoriginal#*\%}" #after
	else
		v4file="launcher.${filename: -3}"
	fi
fi
echo "filename: ${filename}"
echo "version: ${version}"
repobase="${repository//https:\/\/github.com\//}"
repobase="${repobase//https:\/\/gitlab.com\//}"
echo "repobase: ${repobase}"
dev="${repobase%\/*}" #before
name="${repobase#*\/}" #after
originaldev="${dev}"
originalname="${name}"
originalversion="${version}"
test ${app_replacements[${name,,}]+_} && name="${app_replacements[${name,,}]}" # check if a manual override exists
# test ${version_replacements[${name,,}]+_} && version="${version_replacements[${name,,}]}" # check if a manual override exists
if [[ "${name,,}" == "pkforge-switch2" ]]; then
	if [[ "${filename}" == "PKForge-AIO-Animated.nro" ]]; then name="pkforge-animated"; fi
	if [[ "${filename}" == "PKForge-2D.nro" ]]; then name="pkforge"; fi
fi
if [[ "${name,,}" == "ppsspp-nx2" ]]; then
	if [[ "${dev}" == "davidkalil10" ]]; then name="ppsspp-davidkalil"; fi
	if [[ "${dev}" == "XITRIX" ]]; then name="ppsspp-xitrix"; fi
fi
if [[ "${name,,}" == "local-update-tool" ]]; then
	if [[ "${dev}" == "AlexTech01" ]]; then name="local-update-tool"; fi
	if [[ "${dev}" == "Kupie" ]]; then name="local-update-tool-gkc"; fi
fi
echo "dev: ${dev}"
echo "name: ${name}"

extension="${filename: -3}"
file="launcher.${extension}"
path="switch/${name,,}"
versionfile="${path}/${version}.${extension}.txt"

if [[ "${forceupdate}" == "1" ]]; then if [[ -f "${versionfile}" ]]; then rm "${versionfile}"; fi; fi # always keep anything containing "latest" in the branch uptodate

destination="${path}/${name,,}.${extension}"
if [[ "${izdataincluded}" == "1" ]]; then izdatadestination="${path}/${name,,}.izdata"; fi
if [[ "${extension}" == "zip" ]]; then
echo .
echo .
echo ${name}
echo ${filename}
echo ${zippath}
echo ${v4file}
echo .
echo .
	destination="${path}/${name,,}.${extension}"
	extradestination="${path}/${name,,}.nro"
fi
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
    echo wget -q "${github}" -O "${destination}"
	if [[ "${izdataincluded}" == "1" ]]; then wget -q "${izdatagithub}" -O "${izdatadestination}"; fi
    wget -q "${github}" -O "${destination}"
    echo "" > ${versionfile}
fi

# ZIP SUPPORT
if [[ "${extension}" == "zip" ]]; then
	zipbytes=$(wc -c "${destination}" | cut -f1 -d' ')
	zipsha256sum=$(sha256sum "${destination}") && zipsha256sum=${zipsha256sum%% *}
	unzip -p "${destination}" "${zippath}" > "${extradestination}"
	destination="${extradestination}"
fi
# ZIP SUPPORT

# IZDATA SUPPORT
if [[ "${izdataincluded}" == "1" ]]; then
	izdatabytes=$(wc -c "${izdatadestination}" | cut -f1 -d' ')
	izdatasha256sum=$(sha256sum "${izdatadestination}") && izdatasha256sum=${izdatasha256sum%% *}
fi
# IZDATA SUPPORT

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
	printf "%b" "${name_escaped,,}" >> ./github/catalog/artwork.bin # append name
	cat "${raw_image}" >> ./github/catalog/artwork.bin # append artwork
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
if [[ -f "${information}" ]]; then echo "error"; exit; fi

echo
#printf "my version:
printf "
app	${name,,}	${extension}	${version}	${information}
repository	${repository}
file	${bytes}	${sha256sum}	${file}
github	${github}"

usev4=1 # all entries should be put in v4
usev3=0
usev2=0
usev1=0
if [[ "${name,,}" == "iz2s-cheese" ]]; then
	usev3=1;
	if [[ "${extension}" == "iza" ]]; then usev2=1; fi
fi

if [[ "${usev4}" == "1" ]]; then
if [[ "${extension}" == "zip" ]]; then
printf "
app	${name,,}	nro-zip	${version}	${information}
repository	${repository}
file	${bytes}	${sha256sum}	${v4file//.zip/.nro}" >> ./github/catalog/catalog-v4.tsv
if [[ "${izdataincluded}" == "1" ]]; then printf "
file	${izdatabytes}	${izdatasha256sum}	${izdatapath}" >> ./github/catalog/catalog-v4.tsv; fi
printf "
zip	${zipbytes}	${zipsha256sum}	${zippath}
github	${github}" >> ./github/catalog/catalog-v4.tsv
fi
if [[ "${extension}" == "nro" || "${extension}" == "iza" ]]; then
printf "
app	${name,,}	${extension}	${version}	${information}
repository	${repository}
file	${bytes}	${sha256sum}	${v4file}" >> ./github/catalog/catalog-v4.tsv
if [[ "${izdataincluded}" == "1" ]]; then printf "
file	${izdatabytes}	${izdatasha256sum}	${izdatapath}" >> ./github/catalog/catalog-v4.tsv; fi
printf "
${domain}	${github}" >> ./github/catalog/catalog-v4.tsv
fi

if [[ "${name,,}" == "iz2s-cheese" ]]; then information="Update Now	IZMYSH	Tools	A New Version Of IZ2S Cheese Is Available. Update Now To Use The New Catalogue."; fi

if [[ "${usev3}" == "1" ]]; then
printf "
app	${name,,}	${version}	${information}
repository	${repository}
file	${bytes}	${sha256sum}	${file}" >> ./github/catalog/catalog-new.tsv
if [[ "${izdataincluded}" == "1" ]]; then printf "
file	${izdatabytes}	${izdatasha256sum}	${izdatapath}" >> ./github/catalog/catalog-new.tsv; fi
printf "
github	${github}" >> ./github/catalog/catalog-new.tsv
fi

if [[ "${usev2}" == "1" ]]; then
printf "
app	${name,,}	${extension}	${version}	${information}
repository	${repository}
file	${bytes}	${sha256sum}	${file}" >> ./github/catalog/catalog.tsv
if [[ "${izdataincluded}" == "1" ]]; then printf "
file	${izdatabytes}	${izdatasha256sum}	${izdatapath}" >> ./github/catalog/catalog.tsv; fi
printf "
github	${github}" >> ./github/catalog/catalog.tsv
fi
fi

if [[ "${usev2}" == "1" ]]; then
echo "not implemented yet"
fi

echo echo "https://api.github.com/repos/${originaldev}/${originalname}/releases/latest" "${originalversion}" "${path}"\; python3 check-updates.py "https://api.github.com/repos/${originaldev}/${originalname}/releases/latest" "${originalversion}" "${path}"\; sleep 3 >> check-updates.sh
# python3 check-updates.py "https://api.github.com/repos/${dev}/${name}/releases/latest" "${version}" "${path}"

#echo
#printf "original version:
#app	vacootube	iza	1.5.7	VacooTube	IZMYSH	Media	Watch YouTube on Switch 2 with a TV-style interface. Requires VacooTube on a Linux PC and an active IZ2S connection.
#repository	https://github.com/byizmysh/VacooTube
#file	509940	2291046770bc487b16b20704196de6bb961150c16209132268a7faf9a6cb39c2	launcher.iza
#github	https://github.com/byizmysh/VacooTube/releases/download/v1.5.7/vacootube-1.5.7.iza
#"

}



if [[ ! -f ./github/README.md ]]; then
	git clone https://github.com/MarioMasta64/switch2-homebrew-catalog.git ./github/
	pushd github
	git remote add upstream https://github.com/dadadush/switch2-homebrew-catalog.git
	git remote -v
	popd
fi



rm outdated.txt

printf "IZSTORE4" > ./github/catalog/catalog-v4.tsv
printf "IZSTORE3" > ./github/catalog/catalog-new.tsv
printf "IZSTORE2" > ./github/catalog/catalog.tsv
printf "" > check-updates.sh
writeicon=0
while IFS= read -r github; do
	if [[ "${github:0:1}" == '%' ]]; then
		writeicon=1
	else
		if [[ "${github:0:1}" != "#" ]]; then
			execute
		fi
	fi
done < "urls.txt"
printf "
" >> ./github/catalog/catalog-v4.tsv # will fail without ending newline
printf "
" >> ./github/catalog/catalog-new.tsv # will fail without ending newline
printf "
" >> ./github/catalog/catalog.tsv # will fail without ending newline
echo
printf '%s' "${counter_hex}" | xxd -r -p | dd of="./github/catalog/artwork.bin" bs=1 seek="7" conv=notrunc # increment counter



upload=1



if [[ "${upload}" == "1" ]]; then

mv ./github/catalog/artwork.bin artwork.bin.mine
wget "https://github.com/dadadush/switch2-homebrew-catalog/raw/refs/heads/main/catalog/artwork.bin"
mv artwork.bin ./github/catalog/artwork.bin
rm -rf ./github/.github/
rm -rf ./github/scripts/
rm -rf ./github/tests/
cp README-keep-here.md ./github/README.md
push=1
if [[ ${push} == 1 ]]; then
	pushd ./github/
	# merge original section
	git stash
	git fetch --all
	git checkout main
	git pull --ff-only upstream main # dont messup my own work
	git stash pop
	# end merge original section
	git remote set-url origin git@github.com:MarioMasta64/switch2-homebrew-catalog.git
	git config --global user.email "loveme0198@gmail.com"
	git config --global user.name "Isaiah Love"
	git add .
	git commit -m "update catalog"
	git push origin main
	popd
fi
printf "
i dont have a good way to automate izdata/iza icon stuff yet"

# add a way to automatically update the entry order by search replacing a line via its name so basically it would go through the servers file first, locate all the github lines, and then add to the file my list *only* if it doesnt exist after the fact

rm catalog-v4.tsv; wget "https://raw.githubusercontent.com/dadadush/switch2-homebrew-catalog/refs/heads/main/catalog/catalog-v4.tsv"

./donotupload.sh

fi