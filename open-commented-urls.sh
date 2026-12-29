execute() {
echo
if [[ "${github:0:1}" == "#" ]]; then github="${github:1}"; fi
if [[ "${github:0:1}" == " " ]]; then github="${github:1}"; fi
if [[ "${github}" == "" ]]; then return; fi
if [[ "${github:0:1}" != "h" ]]; then return; fi
if [[ "${github:0:1}" == "!" || "${github:0:1}" == "$" || "${github:0:1}" == "%" ]]; then
	github="${github:1}"
	zipurl="${github%@*}" #before
	github="${zipurl}"
fi
if [[ "${github}" == *'%'* ]]; then github="${github%\%*}"; fi
echo "github: ${github}"
repository="${github%\/releases*}" #before
firefox "${repository}"
}

while IFS= read -r github; do
	if [[ "${github:0:1}" == "#" ]]; then
		execute
	fi
done < "urls.txt"