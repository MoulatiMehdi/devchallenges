#!/bin/bash 

VAR=$(ls -d1  ./*  | sed -E "s/^.\///" |xargs -I {} printf '\t\t\t<li><a href="./{}" >{}</a></li>\n') 

cat << EOF 
<!doctype html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<title>Document</title>
		<style></style>
	</head>
	<body>
		<ul>
$VAR
		</ul>
	</body>
</html>
EOF


