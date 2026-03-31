from PIL import Image, ImageDraw, ImageFont
import os

def make_icon(size):
    img = Image.new('RGB', (size, size), color=(13, 13, 13))
    draw = ImageDraw.Draw(img)

    # 金色边框
    border = max(2, size // 32)
    draw.rectangle([border, border, size-border-1, size-border-1],
                   outline=(201, 168, 76), width=border)

    # 「案」字，尽量大
    font_size = int(size * 0.6)
    try:
        font = ImageFont.truetype('C:/Windows/Fonts/msyh.ttc', font_size)
    except:
        try:
            font = ImageFont.truetype('C:/Windows/Fonts/simsun.ttc', font_size)
        except:
            font = ImageFont.load_default()

    text = '案'
    bbox = draw.textbbox((0, 0), text, font=font)
    w = bbox[2] - bbox[0]
    h = bbox[3] - bbox[1]
    x = (size - w) // 2 - bbox[0]
    y = (size - h) // 2 - bbox[1]
    draw.text((x, y), text, fill=(201, 168, 76), font=font)

    return img

sizes = {
    'mipmap-mdpi': 48,
    'mipmap-hdpi': 72,
    'mipmap-xhdpi': 96,
    'mipmap-xxhdpi': 144,
    'mipmap-xxxhdpi': 192,
}

base = 'D:/sanan/android/app/src/main/res'
for folder, size in sizes.items():
    img = make_icon(size)
    path = f'{base}/{folder}/ic_launcher.png'
    img.save(path)
    print(f'Generated {path} ({size}x{size})')

print('Done!')
