from PIL import Image, ImageDraw

# ===== 参数 =====
DPI = 300
A4_SHORT_MM = 210.0
WIDTH_MM = A4_SHORT_MM * 3 / 4 * (1 / 4)   # 原 157.5mm 的 1/4 = 39.375 mm
WIDTH_PX = round(WIDTH_MM / 25.4 * DPI)    # 约 465 px

# 黄金分割矩形：宽/高 = φ
PHI = (1 + 5 ** 0.5) / 2
HEIGHT_PX = round(WIDTH_PX / PHI)          # 约 287 px

BORDER_PX = max(1, round(6 * (1 / 4)))     # 原 6px 的 1/4，至少 1px -> 2px

# ===== 创建透明画布 =====
img = Image.new("RGBA", (WIDTH_PX, HEIGHT_PX), (0, 0, 0, 0))
draw = ImageDraw.Draw(img)

# 画黑色矩形边框（只画边框，不填充）
draw.rectangle(
    [0, 0, WIDTH_PX - 1, HEIGHT_PX - 1],
    outline=(0, 0, 0, 255),
    width=BORDER_PX,
)

# 保存为 PNG，optimize 压缩，尽量小
img.save("golden_rectangle.png", "PNG", optimize=True)
print(f"生成完成: golden_rectangle.png")
print(f"尺寸: {WIDTH_PX} x {HEIGHT_PX} px  ({WIDTH_MM:.2f} x {WIDTH_MM/PHI:.2f} mm @ {DPI} DPI)")
print(f"边框宽度: {BORDER_PX} px")