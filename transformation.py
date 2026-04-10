import re
import json
import pandas as pd

with open('task1_d.json', 'r', encoding='utf-8') as f:
    content = f.read()

content = re.sub(r':(\w+)', r'"\1"', content)
content = content.replace('=>', ':')

data = json.loads(content)

df = pd.DataFrame(data)

df.to_csv('task1_d_clean.csv', index=False, encoding='utf-8')

print("Conversion complete! File saved as 'task1_d_clean.csv'")