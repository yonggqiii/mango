#!/bin/python
import json
import os
d = json.loads(open(os.path.expanduser('~') + '/' + '.cache/wal/colors.json').read())['colors']
colors = { 
           'bordercolor': '0x'+ d['color0'][1:] + 'ee',
           'focuscolor': '0x'+ d['color1'][1:] + 'ee',
           'urgentcolor': '0x'+ d['color2'][1:] + 'ee',
          }
colors = '\n'.join(map(lambda x: x[0]+'='+x[1], colors.items()))
with open(os.path.expanduser('~') + '/' + '.config/mango/colors.conf', 'w+') as f:
    f.write(colors)

