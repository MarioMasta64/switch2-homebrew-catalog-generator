execute() {
if [[ "${github:0:1}" == "$" ]]; then
	izdataincluded=1
	github="${github:1}"
	izdataurl="${github%@*}" #before
	izdatapath="${github#*@}" #after
	izdatagithub="${izdataurl%\/*}/${izdatapath}"
	github="${izdataurl}"
fi
if [[ "${github:0:1}" == "!" ]]; then
	github="${github:1}"
	zipurl="${github%@*}" #before
	zippath="${github#*@}" #after
	github="${zipurl}"
fi
dev="${repobase%\/*}" #before
name="${repobase#*\/}" #after
repository="${github%\/releases*}" #before
end="${github//${repository}\/releases\/download\//}"
version="${end%\/*}" #before
version="${version//v/}"
if [[ "${version}" == "latest" ]]; then forceupdate=1; fi
forceupdate=0; if [[ "${version}" == "latest" ]]; then forceupdate=1; fi
filename="${end#*\/}" #after
repobase="${repository//https:\/\/github.com\//}"
dev="${repobase%\/*}" #before
name="${repobase#*\/}" #after
extension="${filename: -3}"
file="launcher.${extension}"
path="switch/${name,,}"
versionfile="${path}/${version}.${extension}.txt"
echo python3 check-updates.py "https://api.github.com/repos/${dev}/${name}/releases/latest" "${version}" "${path}"

}

while IFS= read -r github; do
	if [[ "${github:0:1}" != "#" ]]; then
		execute
	fi
done < "urls.txt"