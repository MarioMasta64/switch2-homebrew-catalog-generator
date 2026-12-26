while IFS= read -r repository; do
	firefox "${repository//# /}"
done < "missing.txt"