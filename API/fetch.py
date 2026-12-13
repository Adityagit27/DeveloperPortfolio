import json
from pathlib import Path
from urllib.request import urlopen

url = 'https://jsonplaceholder.typicode.com/posts/1'
with urlopen(url, timeout=20) as response:
    data = json.load(response)
    print('HTTP status:', response.status)
path = Path(__file__).with_name('response.json')
path.write_text(json.dumps(data, indent=4) + '\n', encoding='utf-8')
print('Post ID:', data['id'])
print('Title:', data['title'])
print('Saved:', path.name)
