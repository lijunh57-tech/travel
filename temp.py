from pathlib import Path
lines = Path('src/main/webapp/WEB-INF/jsp/index.jsp').read_text(encoding='utf-8').splitlines()
for i,line in enumerate(lines):
    if 'layer.msg' in line or 'window.location' in line:
        print(f"{i+1}: {line}")
