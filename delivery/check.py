from pathlib import Path
from html.parser import HTMLParser


class Page(HTMLParser):
    def __init__(self):
        super().__init__()
        self.tags = set()
        self.links = set()

    def handle_starttag(self, name, attrs):
        self.tags.add(name)
        if name == 'a':
            self.links.add(dict(attrs).get('href'))


for file in ('index.html', 'privacy.html'):
    page = Page()
    page.feed(Path(file).read_text(encoding='utf-8'))
    page.close()
    if not {'html', 'title', 'h1', 'body'} <= page.tags:
        raise SystemExit(f'Incomplete page: {file}')
    if file == 'index.html' and 'privacy.html' not in page.links:
        raise SystemExit('Missing privacy link')
