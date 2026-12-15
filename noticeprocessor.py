import re
import argparse

parser = argparse.ArgumentParser(description="Utility to quickly 'de-tablefy' a stock Alma Letters XSL file. " \
"Takes a file from the 'Old letters' directory, strips the table elements from it and writes the new version to 'New letters'")
parser.add_argument("name", help="Name of file to strip")

args = parser.parse_args()

myfile = "Overdue Notice Letter.xsl"
with open("./Old letters/Letters/" + args.name , "r", encoding="utf-8") as file:
    text = file.read()

# strip out table framework
patterns = ['<table(.*?)>','</table>','<th(.*?)>','</th>','<tr(.*?)>','</tr>']

for pattern in patterns:
    text = re.sub(pattern, "", text)

# replace table cells with paragraphs
text = re.sub(r"<td(.*?)>", "<p>", text)
text = re.sub(r"</td>", "</p>", text)

print(text)

with open("./New letters/Letters/" + args.name, "w", encoding="utf-8") as file:
    file.write(text)