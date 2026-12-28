while IFS= read -r repository; do
	if [[ "${repository:0:1}" != "!" ]]; then firefox "${repository//# /}"; fi
done < "missing.txt"