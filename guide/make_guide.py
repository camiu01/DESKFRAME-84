# Builds DESKFRAME-84_assembly_guide.pdf from guide/step*.png (rendered with -D asm_step=N)
import os
from PIL import Image, ImageDraw, ImageFont
D = os.path.dirname(os.path.abspath(__file__)); W, H = 1754, 1240
F = lambda s, b=False: ImageFont.truetype('C:/Windows/Fonts/' + ('arialbd.ttf' if b else 'arial.ttf'), s)
BG, INK, ACC = (236, 228, 210), (45, 45, 45), (150, 110, 60)

def page(title, lines, img=None, num=None):
    p = Image.new('RGB', (W, H), BG); g = ImageDraw.Draw(p)
    g.rectangle([0, 0, W, 90], fill=(140, 143, 145))
    g.text((40, 22), 'DESKFRAME-84  //  ASSEMBLY GUIDE', font=F(38, True), fill=BG)
    for i in range(4): g.rectangle([W-300+i*60, 30, W-260+i*60, 60], fill=BG)
    y = 130
    if num: g.text((40, y), f'STEP {num}', font=F(34, True), fill=ACC); y += 50
    g.text((40, y), title, font=F(52, True), fill=INK); y += 90
    tw = 560 if img else W-80; font = F(28)
    for l in lines:
        cur = ''
        for wd in l.split():
            t = (cur + ' ' + wd).strip()
            if g.textlength(t, font=font) > tw: g.text((40, y), cur, font=font, fill=INK); y += 40; cur = wd
            else: cur = t
        g.text((40, y), cur, font=font, fill=INK); y += 56
    if img:
        im = Image.open(os.path.join(D, img)).convert('RGB'); im.thumbnail((1080, 810))
        p.paste(im, (W-im.width-40, 200)); g.rectangle([W-im.width-40, 200, W-40, 200+im.height], outline=INK, width=3)
    return p

pages = [page('Retro desk all-in-one: Arzopa 15.6" + Firebat F1P', [
  'Parts: 4 bezel quarters, 4 cover quarters, plate, hump, stand, channel (12 prints, all supportless). No glue, no threaded rod.',
  'Tools: soldering iron with M3 insert tip, driver for M3 countersunk screws.',
  'Hardware: 28x M3x6x5 + 3x M3x5x5 heat-set inserts; countersunk M3: 12x M3x8, 17x M3x12, 4x M3x20, 2x M3x16, 2x M3x6; 4x rubber feet 10 mm; 1x 2.5 mm zip tie.',
  'Cable: USB-C to USB-C 25-30 cm, one end 90 deg, video (DP Alt Mode), 10 Gbps+, 60 W+ PD.',
  'Measure first: VESA thread (M3/M4), PC side-hole position, monitor control positions.'], '../docs/images/render_back.png')]
steps = [
  ('Inserts + bezel', ['Melt the inserts: 22 in the bezel pillars, 6 in the plate, 1 in the cover channel boss, 2 in the kickstand knuckle ends (the 3 short M3x5x5 go in the channel boss and the kickstand) (~200 C PLA / 230 C PETG).', 'Peel the anti-lift discs and the brim off the bezel quarters, deburr the edges with a blade.', 'Lay the 4 bezel quarters face-down on a soft cloth and butt the seams together.'], 'step1.png'),
  ('Monitor in', ['Plug the 90 deg USB-C into the LOWER left port, cable bent toward the back.', 'Drop the monitor face-down into the bezel: the black border hides under the chamfered lip, controls line up with the right-side cutout.'], 'step2.png'),
  ('Plate + rear cover', ['Screw the plate onto the cover quarters FROM THE INSIDE: M3x8 lower corners, M3x12 upper corners, heads toward the monitor.', 'Lay the cover on the monitor: the riser rests on the 71.2 mm step. Pass the USB-C cable through the left slot.', 'Screw the cover to the pillars: M3x8 lower zone (8), M3x12 upper zone (14). The cover bridges the bezel seams and locks the frame.'], 'step3.png'),
  ('Cable channel', ['Slide the channel tongue into the pocket under the plate left edge.', 'Screw the channel tab to the cover boss with one M3x12.', 'Lay the USB-C cable in the channel.'], 'step4.png'),
  ('Mini PC', ['Screw the Firebat to the VESA standoffs with 4x M3x20 (M4x20 if your unit is M4), I/O panel facing the cable side.', 'Plug USB4 and the DC-in. The rear panel (vents, HDMI, DP, LAN, USB-A) stays open on the right side.'], 'step5.png'),
  ('Hump', ['Slide the hump over the PC: I/O window on the cable side, rear panel open on the other side; both side windows are closed by the plate.', 'Fix the 2 tabs (top and bottom) to the plate with M3x8, then the 2 side screws M3x6 into the PC threaded holes (the top one through the hole in the handle).', 'Tie the DC cable to the anchor under the hump with a 2.5 mm zip tie.'], 'step6.png'),
  ('Kickstand', ['Place the stand knuckle between the hump knuckles.', 'Drive one M3x16 per side through the hump knuckle into the stand insert. Snug: the screw head sets the hinge friction.', 'Open the stand until the stop tab touches the hump: the screen sits at 70 deg.', 'Stick 2 rubber feet in the bezel foot recesses and 2 on the kickstand pad. Done.'], 'step7.png')]
pages += [page(t, l, i, n+1) for n, (t, l, i) in enumerate(steps)]
out = os.path.join(D, '..', 'DESKFRAME-84_assembly_guide.pdf')
pages[0].save(out, save_all=True, append_images=pages[1:], resolution=150)
print('pages', len(pages))
