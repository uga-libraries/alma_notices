import re

with open("./Overdue Notice Letter.xsl", "r", encoding="utf-8") as file:
    text = file.read()

# Search for a specific pattern
match = re.search(r"Order #\d+", text)
if match:
    print("Found:", match.group())


