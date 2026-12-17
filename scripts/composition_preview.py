"""Render theme-owned QML composition primitives as illustrative website SVGs.

Only the small declarative vocabulary in Composition.qml is accepted. Unknown
expressions fail generation so website previews cannot silently drift to a
shared fallback. Native QML screenshots remain the authoritative review.
"""
import ast
import html
import json
from pathlib import Path
import re


def number(expression):
    expression = expression.replace('stage.width', '(1920/1.35)').replace('stage.height', '(1080/1.35)')
    def visit(node):
        if isinstance(node, ast.Constant) and isinstance(node.value, (int, float)):
            return node.value
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
            return -visit(node.operand)
        if isinstance(node, ast.BinOp):
            left, right = visit(node.left), visit(node.right)
            if isinstance(node.op, ast.Add): return left + right
            if isinstance(node.op, ast.Sub): return left - right
            if isinstance(node.op, ast.Mult): return left * right
            if isinstance(node.op, ast.Div): return left / right
        raise ValueError(f'Unsupported preview expression: {expression}')
    return round(visit(ast.parse(expression, mode='eval').body), 3)


def properties(block):
    return dict(re.findall(r'([\w.]+)\s*:\s*([^;]+)(?:;|$)', block))


def svg_preview(directory, theme):
    main = (directory / 'Main.qml').read_text()
    style = main.split('Composition {', 1)[1].split('\n    }', 1)[0]
    palette = {'accent': theme['accent'], 'title': theme['name']}
    for key in ('surface', 'foreground', 'fontFamily'):
        match = re.search(r'\b' + key + r':\s*"([^"]+)"', style)
        if not match:
            raise ValueError(f'{directory.name}: missing preview {key}')
        palette[key] = match[1]
    def value(expression):
        expression = expression.strip()
        if expression.startswith('design.'):
            return palette[expression[7:]]
        return json.loads(expression)
    def color(expression):
        raw = value(expression)
        if raw.startswith('#') and len(raw) == 9:
            return '#' + raw[3:] + raw[1:3]
        return raw
    def esc(value): return html.escape(str(value), quote=True)
    parts = ['<svg class="composition-preview" viewBox="0 0 1920 1080" xmlns="http://www.w3.org/2000/svg" aria-hidden="true"><g transform="scale(1.35)">']
    for kind, block in re.findall(r'(Rectangle|Text|Common\.LoginForm)\s*\{([^{}]*)\}', (directory / 'Composition.qml').read_text()):
        p = properties(block)
        x, y = number(p.get('x', '0')), number(p.get('y', '0'))
        if kind == 'Rectangle':
            w, h = number(p['width']), number(p['height'])
            radius = min(number(p.get('radius', '0')), w / 2, h / 2)
            parts.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{radius}" fill="{esc(color(p["color"]))}" stroke="{esc(color(p.get("border.color", chr(34)+"transparent"+chr(34))))}" stroke-width="{number(p.get("border.width", "0"))}"/>')
        elif kind == 'Text':
            label = '__CLOCK__' if p['text'].strip() == 'design.clockText' else value(p['text'])
            size = number(p['font.pixelSize'])
            family = value(p['font.family'])
            for index, line in enumerate(label.split('\n')):
                parts.append(f'<text x="{x}" y="{y + index * size * 1.2}" dominant-baseline="text-before-edge" fill="{esc(color(p["color"]))}" font-family="{esc(family)}" font-size="{size}" font-weight="{700 if p.get("font.bold", "").strip() == "true" else 400}" font-style="{"italic" if p.get("font.italic", "").strip() == "true" else "normal"}">{esc(line)}</text>')
        else:
            width = number(p['width'])
            horizontal = p['horizontal'].strip() == 'true'
            field_width = (width - 24) * .36 if horizontal else width
            radius = number(p['cornerRadius'])
            foreground = color(p['foreground'])
            surface = color('design.surface') if p['surface'].startswith('Qt.tint') else color(p['surface'])
            for index, label in enumerate(('Kadhir  ▾', 'Password', 'Sign in')):
                fx = x + index * (field_width + 12) if horizontal else x
                fy = y if horizontal else y + index * 62
                fw = width - 2 * (field_width + 12) if horizontal and index == 2 else field_width
                fill = theme['accent'] if index == 2 else surface
                ink = foreground
                if index == 2:
                    rgb = [int(theme['accent'][i:i+2], 16) / 255 for i in (1,3,5)]
                    ink = '#101010' if sum(a*b for a,b in zip(rgb, (.2126,.7152,.0722))) > .5 else '#ffffff'
                parts.append(f'<rect x="{fx}" y="{fy}" width="{fw}" height="48" rx="{radius}" fill="{esc(fill)}" stroke="{esc(foreground) if index < 2 else esc(fill)}" stroke-opacity="0.35"/>')
                parts.append(f'<text x="{fx + (fw/2 if index == 2 else 12)}" y="{fy+24}" dominant-baseline="central" text-anchor="{"middle" if index == 2 else "start"}" fill="{esc(ink)}" font-family="sans-serif" font-size="18" font-weight="{700 if index == 2 else 400}">{label}</text>')
    parts.append('</g></svg>')
    return ''.join(parts)


def outputs(repo, themes):
    # Existing first thirty desktop previews are hand-designed HTML. The later
    # themes use their local composition as the single source for SVG previews.
    previews = {t['id']: svg_preview(repo / 'themes' / t['id'], t) for t in themes if 'id: desktop' in (repo / 'themes' / t['id'] / 'Main.qml').read_text()}
    return {repo / 'website/compositions.js': '// Generated by scripts/generate.py from theme Composition.qml files.\nwindow.THEME_COMPOSITIONS = ' + json.dumps(previews, indent=2) + ';\n'}
