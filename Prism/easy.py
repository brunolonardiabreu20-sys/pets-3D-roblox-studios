"""First five Prism studies. All dimensions in studs, with +Z facing the viewer."""


def pet01(m):
    """Prickle. Each right triangle spends just one of the thirty parts."""
    m.view = (.42, .28, 1)
    m.joint('Bloom', (0, 3.40, .495), rot=(0, 0, -22))
    b = m.box
    b('Cactus', (0, 1.61, -.28), (3.51, 2.46, 3.20), '12A379')
    b('Apricot', (0, 1.56, 1.34), (3.04, 2.11, .96), 'FFCB7F')
    b('Muzzle', (0, 1.26, 1.914), (1.071, .717, .654), 'FFF3BD')
    b('Nose', (0, 1.496, 2.29), (.479, .39, .329), '302435')
    for s in (-1, 1):
        for z in (-1.17, 1.19):
            b('Paw', (.985*s, .295, z), (.82, .59, 1.12), '9B4839')
        b('Ear', (1.279*s, 2.52, 1.432), (.622, .731, .651), 'EE8A52',
          (0, 0, -22*s))
        b('Eye', (.909*s, 1.792, 1.85), (.515, .617, .129), '281F36')
        b('Glint', (.909*s-.076, 1.923, 1.928), (.192, .194, .055), 'FFFFF2')
        b('Cheek', (1.12*s, 1.24, 1.847), (.517, .218, .093), 'FF6B61')
        # Back and flanks alternate in depth so the shorter spikes stay visible.
        for x, y, z, d, h, col in (
            (.92, 2.77, -.835, 1.66, 1.406, '056755'),
            (1.52, 2.72, .574, 1.19, .82, 'A4DD33'),
            (2.42, 2.396, -.638, 1.71, .903, '51CF49'),
            (2.351, 1.667, .54, 1.14, .77, 'C5ED47'),
            (2.20, 1.165, -.857, 1.67, .561, '077F58'),
        ):
            # Keep the right angle at the inside lower corner.
            low = y if x < 1.6 else y-h*.68
            inner = x-.859
            m.tri('Spine', (inner*s, low, z), (x*s, low, z),
                  ((x if x < 1.6 else inner)*s, low+h, z), col, d)
    b('Bud', (0, 3.17, .495), (.633, .88, .827), '4DD349')
    for angle in (-45, 45):
        b('Petal', (0, 3.557, .793 + angle*.001), (.52, 1.273, .527),
          'FF376D', (0, 0, angle), 'Bloom')
    b('Pollen', (0, 3.582, 1.138), (.46, .46, .296), 'FFCB11',
      (0, 0, 45), 'Bloom')


def pet02(m):
    """Kiln. The rest of the body is identical in both expressions."""
    m.hero = 1
    m.view = (.27, .226, 1)
    b, t, cut = m.box, m.tri, m.cut
    coal, soot, basalt = '20172E', '38243E', '58304A'
    rust, scarlet, hot, fire, sun = '98233C', 'EC3232', 'FF6517', 'FFAB19', 'FFF47A'
    cut('Body', (0, 1.173, -.432), (2.751, 1.717, 2.838), soot, .346)
    cut('Mane', (0, 1.278, .744), (2.889, 1.505, 1.353), scarlet, .323)
    cut('Head', (0, 2.542, .71), (3.462, 2.579, 2.28), soot, .373)
    for s in (-1, 1):
        for z in (-1.256, .917):
            x = s*(.901 if z > 0 else 1.036)
            cut('Paw', (x, .385, z), (.91, .77, 1.332), coal, .123)
            b('Ankle', (x, .736, z-.078), (.847, .368, 1.068), basalt)
            b('CinderBand', (x, .611, z-.044), (.866, .125, 1.194), hot)
            for toe in (-1, 1):
                b('Claw', (x+.171*toe, .243, z+.67), (.192, .164, .121), rust)
        ear, lid = ('EarR', 'LidR') if s > 0 else ('EarL', 'LidL')
        m.joint(ear, (s*1.026, 3.571, .918), rot=(0, 0, 51*s))
        t('EarShell', (.546*s, 3.677, .918), (1.553*s, 3.134, .918),
          (2.842*s, 4.113, .918), coal, 1.106, ear)
        t('Ember', (.796*s, 3.738, 1.478), (1.531*s, 3.311, 1.478),
          (2.646*s, 4.03, 1.478), hot, .097, ear)
        t('Kindling', (1.019*s, 3.703, 1.541), (1.443*s, 3.51, 1.541),
          (2.067*s, 3.879, 1.541), sun, .067, ear)
        # A dark lobe, an orange folded plane and two sharp cheek tufts.
        t('Ruff', (1.036*s, 2.123, 1.532), (1.364*s, 1.247, 1.532),
          (2.323*s, 2.34, 1.532), rust, .811)
        t('RuffLight', (1.064*s, 2.069, 1.967), (1.323*s, 1.31, 1.967),
          (2.218*s, 2.278, 1.967), hot, .09)
        t('Tuft', (.264*s, 1.402, 1.791), (1.07*s, 2.113, 1.791),
          (1.708*s, 1.009, 1.791), scarlet, .487)
        t('TuftTip', (.596*s, 1.576, 2.06), (1.016*s, 1.957, 2.06),
          (1.602*s, 1.104, 2.06), fire, .058)
        t('Temple', (1.056*s, 3.814, 1.862), (1.72*s, 3.266, 1.862),
          (1.473*s, 2.933, 1.862), scarlet, .075)
        t('Fissure', (1.126*s, 3.723, 1.905), (1.616*s, 3.248, 1.905),
          (1.464*s, 3.114, 1.905), fire, .055)
        for i in range(3):
            b('Fleck', (s*1.741, 2.374+i*.313, 1.188-i*.458),
              (.094, .276, .303), (hot, scarlet, rust)[i], (45, 0, 0))
        x = s*.809
        b('Socket', (x, 2.558, 1.882), (.893, 1.024, .16), coal)
        b('Iris', (x, 2.595, 1.992), (.685, .803, .093), hot)
        b('IrisFire', (x, 2.368, 2.048), (.657, .287, .05), fire)
        b('Pupil', (x, 2.62, 2.101), (.329, .65, .106), coal)
        b('Glint', (x-.137, 2.829, 2.166), (.185, .194, .079), 'FFF8C5')
        b('Spark', (x+.169, 2.418, 2.168), (.095, .087, .066), sun)
        m.joint(lid, (x, 2.746, 2.21), rot=(0, 0, 12*s), move=(0, .728, 0))
        b('Eyelid', (x, 2.707, 2.037), (1.067, .82, .427), soot, group=lid)
        b('Lash', (x, 2.293, 2.237), (1.087, .16, .099), coal,
          (0, 0, -5*s), lid)
        b('EmberBrow', (x, 2.509, 2.269), (.63, .106, .074), scarlet,
          (0, 0, -5*s), lid)
    cut('Muzzle', (0, 1.761, 1.95), (1.33, .814, .76), basalt, .153)
    b('Grin', (0, 1.585, 2.367), (.388, .117, .088), coal)
    b('Nose', (0, 1.982, 2.395), (.475, .262, .228), coal)
    t('NoseTip', (-.226, 1.87, 2.393), (.226, 1.87, 2.393),
      (0, 1.687, 2.393), coal, .229)
    for r, y, z, color in ((.241, 3.326, 1.895, hot), (.133, 3.374, 1.977, sun)):
        b('Blaze', (0, y, z), (r, r*1.374, .096), color, (0, 0, 45))
    # The tail lifts as one rigid brush from a concealed point behind the hips.
    m.joint('Tail', (.773, .984, -1.269), rot=(0, 0, 39))
    root = (.773, .984, -1.269)
    m.line('BrushRoot', root, (2.05, .776, -1.285), .945, .821, rust, 'Tail')
    cut('Brush', (2.987, 1.028, -1.227), (2.638, 1.554, 1.374),
        scarlet, .34, (0, 0, 12), 'Tail')
    for i, (x, y, z, width, height, color) in enumerate((
        (2.022, 1.332, -.996, 1.405, 1.11, scarlet),
        (2.74, 1.601, -1.016, 1.332, 1.18, hot),
        (3.324, 1.378, -1.203, 1.682, 1.261, fire),
        (3.413, .721, -1.123, 1.762, .829, hot),
    )):
        t('Flame', (x, y-.245, z), (x+width*.672, y-.472, z),
          (x+width, y+height, z), color, 1.314-i*.048, 'Tail')
    t('Lava', (2.023, 1.13, -.498), (3.069, .584, -.498),
      (4.564, 1.935, -.498), hot, .154, 'Tail')
    t('FlameTip', (2.869, 1.028, -.392), (3.54, .984, -.392),
      (4.897, 2.492, -.392), sun, .098, 'Tail')
    for x, y in ((2.578, 1.537), (3.794, 1.818)):
        b('Coal', (x, y, -.309), (.193, .193, .103), scarlet, (0, 0, 45), 'Tail')


def pet03(m):
    """Sora. Ridged wing fans with different planes visible above and below."""
    m.view = (.246, .27, 1)
    m.hero = .26
    b, t, cut = m.box, m.tri, m.cut
    ink, indigo, blue, azure = '161938', '2C2B6C', '414EC3', '238AD3'
    sea, foam, snow, gold, yolk = '00CDC4', '90FAEC', 'FFF5DF', 'FFAD18', 'FFE768'
    cut('Breast', (0, 1.537, -.196), (2.477, 2.279, 1.957), blue, .601)
    cut('Hood', (0, 3.037, .076), (3.039, 2.489, 2.113), indigo, .465)
    # An ivory folded breast with a raised central gutter and chevrons.
    for s in (-1, 1):
        t('Bib', (0, .444, .872), (1.305*s, 2.136, .876),
          (0, 2.161, 1.267), snow if s > 0 else 'B9E9EC', .145)
        for i in range(2):
            y = 1.781-.423*i
            z = 1.205-.086*i
            t('Chevron', (0, y, z+.119), (s*(.594-i*.162), y+.132, z-.104),
              (0, y-.289, z+.055), azure if i == 0 else sea, .087)
        b('Ankle', (s*.543, .385, .019), (.445, .485, .587), gold)
        for j in range(-1, 2):
            b('Talon', (s*(.557+.222*j), .133, .307-.092*abs(j)),
              (.202, .266, .854-.139*abs(j)), yolk, (0, s*j*10, 0))
        t('EarFold', (s*.35, 4.093, .047), (s*1.38, 3.511, .047),
          (s*1.912, 4.964, .047), indigo, 1.066)
        t('EarLiner', (s*.836, 4.154, .611), (s*1.372, 3.968, .611),
          (s*1.794, 4.781, .611), sea, .095)
        # Nested eye masks are made from clipped squares.
        x = s*.689
        cut('Mask', (x, 3.023, 1.154), (1.368, 1.708, .323), snow, .371)
        cut('EyeRim', (x, 3.058, 1.329), (1.157, 1.308, .147), ink, .29)
        cut('Eye', (x, 3.058, 1.439), (1.029, 1.162, .149), gold, .229)
        b('Pupil', (x, 3.073, 1.539), (.735, .791, .13), ink, (0, 0, 8*s))
        b('Reflection', (x-.128, 3.24, 1.618), (.273, .281, .056), snow,
          (0, 0, 45))
        b('Spark', (x+.168, 2.926, 1.627), (.133, .137, .062), foam)
        t('Brow', (0, 3.684, 1.273), (1.54*s, 4.143, 1.273),
          (s*.673, 3.789, 1.363), sea, .13)
        t('Cheek', (s*1.047, 2.461, 1.139), (s*1.757, 2.704, 1.139),
          (s*1.457, 2.177, 1.139), azure, .271)
        t('Bill', (-.014*s, 3.007+.008*s, 1.843), (s*.296, 2.936, 1.293),
          (-.014*s, 2.404, 1.429+.008*s), gold if s > 0 else yolk, .199)
        t('Forehead', (0, 3.317, 1.384), (s*.453, 4.187, 1.101),
          (0, 4.251, 1.231), blue if s > 0 else azure, .125)
        # Each pair of triangles shares a raised ridge. The tips fan toward
        # the rear as well as outward so the fan remains legible from above.
        wing = 'FanR' if s > 0 else 'FanL'
        root = (s*.965, 2.291, -.534)
        m.joint(wing, root, rot=(-8, s*10, 26*s))
        outline = [
            (1.181, 2.864, -.712), (3.654, 3.516, -.405),
            (4.536, 3.665, -1.974), (3.368, 2.549, -1.115),
            (3.907, 2.235, -2.376), (2.784, 1.917, -.932),
            (3.124, 1.296, -2.348), (2.124, 1.513, -.79),
            (2.113, .688, -2.183), (1.023, .902, -1.236),
        ]
        colors = [foam, sea, '007B98', azure, blue, indigo, '5351BB', azure, sea]
        mirrored = [(s*xx, yy, zz) for xx, yy, zz in outline]
        for j, (a, c) in enumerate(zip(mirrored, mirrored[1:])):
            t('WingFold', root, a, c, colors[j], .158, wing)
            if j % 2:
                def inset(u, v):
                    return tuple(u*aa + v*rr + (1-u-v)*cc for aa, rr, cc in zip(a, root, c))
                t('FoldTip', inset(.302, .029), inset(.041, .315), inset(.042, .029),
                  yolk if j == 1 else foam, .202, wing)
        t('TailFan', (s*.816, 1.432, -.977), (s*1.089, .397, -2.218),
          (0, .68, -1.695), ink, .234)
        for i in range(2):
            t('BackFeather', (s*.041, 3.644-.617*i, -1.024-.159*i),
              (s*1.373, 3.753-.658*i, -1.017-.15*i),
              (s*.723, 2.876-.645*i, -1.173-.188*i), (azure, sea)[i], .122)
    t('TailKeel', (-.711, 1.324, -.976), (.711, 1.324, -.976),
      (0, .263, -2.738), sea, .244)
    b('CrestJewel', (0, 3.877, 1.392), (.316, .316, .108), yolk,
      (0, 0, 45))


def pet04(m):
    """Gulp. A hollow coffer with an upside-down face under the crown."""
    m.hero = .783
    m.view = (.344, .373, 1)
    b, t, cut = m.box, m.tri, m.cut
    dark, iron, plank, heart = '251632', '393057', '863947', 'B65440'
    bronze, brass, gold, light = 'A54A22', 'DA771B', 'FFAF1B', 'FFE35C'
    gum, red, ivory, gem = '74103F', 'E32B53', 'FFF2BC', '08DED4'
    b('Floor', (0, .377, 0), (4.622, .381, 3.298), dark)
    b('Plinth', (0, .254, 0), (4.897, .232, 3.564), bronze)
    b('Railing', (0, .438, 0), (4.802, .184, 3.476), gold)
    for s in (-1, 1):
        b('Wall', (0, 1.18, 1.545*s), (4.493, 1.434, .299), dark)
        b('Wall', (s*2.116, 1.181, 0), (.286, 1.434, 2.815), dark)
        b('Rail', (0, 1.807, 1.596*s), (4.866, .208, .379), brass)
        b('Rail', (s*2.227, 1.807, 0), (.377, .206, 2.852), brass)
        for j in range(3):
            tint = (heart, plank, heart)[j]
            b('FrontBoard', (0, .727+.376*j, 1.715*s), (4.559, .349, .118), tint)
            b('SideBoard', (s*2.281, .727+.376*j, 0), (.109, .349, 3.373), tint)
        for k in (-1, 1):
            b('Foot', (s*2.079, .159, 1.478*k), (.644, .318, .619), iron)
            b('Post', (s*2.205, 1.083, 1.611*k), (.369, 1.453, .405), brass)
            b('Band', (s*1.546, 1.121, k*1.727), (.363, 1.544, .246), iron)
            for y in (.745, 1.482):
                b('Rivet', (s*1.546, y, k*1.875), (.164, .164, .116), gold,
                  (0, 0, 45))
        for y in (.785, 1.521):
            b('HandleMount', (s*2.406, y, 0), (.192, .217, .584), iron)
        b('Grip', (s*2.56, 1.151, 0), (.202, .772, .192), gold)
    # The medallion stays below the open seam, leaving the lid unobstructed.
    b('Escutcheon', (0, 1.148, 1.863), (1.051, 1.051, .211), gold, (0, 0, 45))
    b('Enamel', (0, 1.148, 1.98), (.817, .817, .131), dark, (0, 0, 45))
    b('Lock', (0, 1.279, 2.05), (.309, .309, .096), gem, (0, 0, 45))
    b('Keyslot', (0, 1.044, 2.058), (.173, .345, .091), gem)
    # The tongue stays on the floor of the hollow box, clear of the canines.
    b('Mouth', (0, .61, 0), (3.923, .197, 2.76), gum)
    cut('Tongue', (0, .772, -.044), (1.949, 2.245, .289), red, .41, (90, 0, 0))
    b('Crease', (0, .924, -.433), (.093, .054, 1.29), gum)
    for s in (-1, 1):
        b('Gloss', (s*.626, .926, .408), (.146, .047, .478), 'FF7190')

    # The teeth pivot up out of the cavity. Their maximum swept radius remains
    # smaller than the distance to the front inner wall, even at the tips.
    hinge = (0, 1.935, -1.806)
    m.joint('Lid', hinge, rot=(-100, 0, 0))
    for s in (-1, 1):
        b('Pivot', (s*2.031, hinge[1], hinge[2]), (.611, .237, .25), dark)
        b('Endcap', (s*2.361, hinge[1], hinge[2]), (.14, .203, .221),
          gold, (45, 0, 0))
    b('LidRail', (0, 2.038, 0), (4.823, .202, 3.584), gold, group='Lid')
    b('LidBottom', (0, 2.204, 0), (4.763, .238, 3.521), dark, group='Lid')
    cut('Cabinet', (0, 2.721, 0), (3.44, 1.19, 4.593),
        plank, .497, (0, 90, 0), 'Lid')
    for s in (-1, 1):
        b('LidSlat', (0, 2.446, s*1.621), (4.641, .304, .209), heart,
          (s*-17, 0, 0), 'Lid')
        b('LidCrown', (0, 3.303, s*.582), (4.63, .133, 1.134), heart, group='Lid')
        b('LidShoulder', (0, 3.071, s*1.468), (4.627, .122, .734), heart,
          (s*45, 0, 0), 'Lid')
        for x, width, tone in ((s*1.546, .394, iron), (s*2.215, .293, brass)):
            cut('LidHoop', (x, 2.72, 0), (3.616, 1.449, width),
                tone, .564, (0, 90, 0), 'Lid')
            for z in (-.847, .847):
                b('Stud', (x, 3.476, z), (.174, .109, .168), light,
                  (0, 45, 0), 'Lid')
        b('LidTrim', (s*2.353, 2.654, 0), (.115, .84, .843), dark,
          (45, 0, 0), 'Lid')
        b('SideGem', (s*2.418, 2.654, 0), (.101, .539, .538), gem,
          (45, 0, 0), 'Lid')
    b('Palate', (0, 1.868, -.008), (3.87, .181, 2.54), dark, group='Lid')
    for s in (-1, 1):
        x = s*.918
        # The eye is built in XZ. Unlocking the chest rotates it toward +Z.
        cut('Socket', (x, 1.767, -.272), (1.339, 1.206, .145),
            gum, .326, (90, 0, 0), 'Lid')
        cut('Iris', (x, 1.649, -.272), (1.068, 1.043, .14),
            gold, .242, (90, 0, 0), 'Lid')
        b('Pupil', (x, 1.544, -.26), (.305, .115, .915), dark, group='Lid')
        b('Gleam', (x-.107, 1.473, -.022), (.208, .085, .201), ivory,
          (0, 45, 0), 'Lid')
        b('Brow', (x, 1.491, .195), (1.334, .137, .248), red,
          (0, -16*s, 0), 'Lid')
    b('Gums', (0, 1.793, .961), (3.759, .303, .482), red, group='Lid')
    for i in range(-3, 4):
        x = .513*i
        tip = (1.184, 1.276, 1.041, 1.249)[abs(i)]
        t('Tooth', (x-.241, 1.699, .963), (x+.241, 1.699, .963),
          (x*.96, tip, .963), ivory, .362, 'Lid')


def pet05(m):
    """Cabana. The complete beach hut lifts off a ridged, self-contained shell."""
    m.view = (.414, .25, 1)
    m.hero = 0
    b, t, cut = m.box, m.tri, m.cut
    ink, marine, reef, lagoon, foam = '121B41', '164986', '11759B', '03C6C0', '76FFF1'
    pink, red, orange, blush = 'A41647', 'EF3236', 'FF6238', 'FFAC70'
    honey, yellow, white, wood = 'E58023', 'FFCF24', 'FFF5D6', '874739'
    cut('Shell', (0, 1.511, -.508), (3.42, 2.103, 2.268), marine, .478)
    cut('Back', (0, 1.507, -1.531), (2.759, 1.752, .811), reef, .428)
    cut('Body', (0, 1.073, .978), (2.897, 1.365, 1.758), orange, .292)
    cut('Chin', (0, .796, 1.339), (2.429, .734, 1.129), blush, .228)
    for s in (-1, 1):
        # Spiral inlay and ridges stay on the shell after detachment.
        x = s*1.724
        b('Scute', (x, 1.542, -.571), (.094, 1.472, 1.488), lagoon,
          (45, 0, 0))
        b('Spiral', (x+.06*s, 1.537, -.573), (.087, 1.043, 1.034), marine,
          (45, 0, 0))
        b('Pearl', (x+.114*s, 1.54, -.569), (.077, .55, .546), foam,
          (45, 0, 0))
        for j in range(3):
            z = -.99+.84*j
            end = (s*(2.657-.176*abs(j-1)), .233, z-.185+.13*j)
            knee = (s*(2.141-.18*abs(j-1)), .83, z)
            m.line('Hip', (s*1.347, .741, z-.035), knee, .441, .387, pink)
            m.line('Leg', knee, end, .401, .322, red)
            b('Knee', knee, (.414, .414, .414), orange, (0, 0, 45))
            b('Foot', end, (.441, .466, .455), pink)
        # Two asymmetric tines leave a visible notch in each raised claw.
        m.line('Arm', (s*1.061, 1.034, 1.072), (s*2.151, 1.472, 1.199),
               .649, .522, pink)
        b('Cuff', (s*1.817, 1.359, 1.185), (.276, .734, .816), blush,
          (0, 0, s*21))
        cut('Pincer', (s*2.565, 1.756, 1.183), (1.378, 1.242, 1.025),
            red, .306, (0, 0, -s*16))
        t('Claw', (s*2.598, 1.873, 1.185), (s*3.382, 2.068, 1.185),
          (s*3.123, 3.159, 1.185), orange, .943)
        t('ClawTip', (s*2.916, 2.699, 1.189), (s*3.283, 2.632, 1.189),
          (s*3.071, 3.287, 1.189), white, .968)
        t('Thumb', (s*2.533, 2.026, 1.196), (s*1.875, 1.927, 1.196),
          (s*2.162, 2.799, 1.196), red, .835)
        b('Shine', (s*2.312, 1.922, 1.722), (.236, .221, .082), blush,
          (0, 0, 45))
        b('Spot', (s*2.588, 1.653, 1.714), (.137, .133, .071), blush,
          (0, 0, 45))
        m.line('Eyestalk', (s*.683, 1.632, 1.245), (s*.84, 2.532, 1.301),
               .324, .447, red)
        eye = s*.873
        cut('EyeCup', (eye, 2.403, 1.405), (.98, 1.122, .917), orange, .201)
        cut('Sclera', (eye, 2.461, 1.813), (.888, .987, .322), white, .158)
        b('Eye', (eye-s*.076, 2.46, 1.982), (.552, .719, .162), ink)
        b('Iris', (eye-s*.076, 2.202, 2.074), (.49, .154, .073), reef)
        b('Glint', (eye-s*.076-.071, 2.571, 2.086), (.223, .235, .078), white)
        b('Blush', (s*.987, 1.338, 1.872), (.52, .186, .09), 'FF967D')
        b('Freckle', (s*1.06, 1.581, 1.868), (.117, .118, .09), white,
          (0, 0, 45))
    cut('Smile', (0, 1.262, 1.894), (1.032, .52, .127), ink, .176)
    b('Tongue', (0, 1.128, 1.981), (.483, .173, .066), 'FF477B')
    b('Tooth', (-.213, 1.427, 1.984), (.211, .183, .079), white)

    # The root height is the exact height of the shell. At the endpoint
    # the deck has landed on y=0, outside the reach of the right claw.
    m.joint('Hut', (0, 2.5625, -.553), move=(5.903, -2.5625, 0),
            arc=(0, 2.114, 0))

    def cabin(label, pos, size, tint, rot=(0, 0, 0)):
        b(label, pos, size, tint, rot, 'Hut')

    cabin('Deck', (0, 2.671, -.553), (3.236, .217, 2.211), wood)
    cabin('DeckRail', (0, 2.811, -.553), (3.304, .154, 2.285), honey)
    cabin('Cabin', (0, 3.64, -.702), (2.77, 1.562, 1.719), reef)
    for j in range(5):
        cabin('Siding', (0, 3.049+j*.293, .177), (2.692, .269, .149),
              '10C5BF' if j%2 else '29DBCD')
    cabin('DoorCase', (-.515, 3.597, .283), (1.021, 1.44, .199), white)
    cabin('Door', (-.515, 3.545, .392), (.789, 1.315, .103), marine)
    cabin('Light', (-.507, 3.871, .461), (.493, .441, .079), yellow)
    cabin('Latch', (-.293, 3.381, .498), (.157, .157, .137), honey, (0, 0, 45))
    cabin('Porthole', (.736, 3.647, .271), (.631, .631, .158), white, (0, 0, 45))
    cabin('Pane', (.736, 3.647, .362), (.438, .438, .115), marine, (0, 0, 45))
    cabin('Reflection', (.696, 3.712, .431), (.187, .161, .058), foam,
          (0, 0, 45))
    cabin('Eave', (0, 4.386, -.661), (3.135, .178, 2.009), wood)
    t('Gable', (-1.467, 4.458, -.668), (1.467, 4.458, -.668),
      (0, 5.438, -.668), yellow, 1.941, 'Hut')
    cabin('GableVent', (0, 4.831, .346), (.392, .392, .139), honey, (0, 0, 45))
    cabin('Vent', (0, 4.831, .421), (.225, .226, .088), wood, (0, 0, 45))
    for s in (-1, 1):
        for z in (.169, -1.472):
            cabin('Corner', (s*1.309, 3.623, z), (.233, 1.531, .247), white)
        cabin('Window', (s*1.411, 3.621, -.635), (.17, .896, .834), white)
        cabin('Glass', (s*1.506, 3.624, -.637), (.103, .699, .653), marine)
        cabin('Shutter', (s*1.564, 3.61, -.639), (.073, .751, .102), lagoon)
        cabin('Roof', (s*.883, 4.941, -.589), (2.134, .226, 2.437),
              red, (0, 0, -s*32))
        for j in range(6):
            cabin('Tile', (s*.96, 5.066, .404-.39*j), (2.128, .152, .368),
                  'FF476C' if j%2 else 'FF7953', (0, 0, -s*32))
        cabin('Fascia', (s*.883, 4.963, .668), (2.172, .204, .161),
              white, (0, 0, -s*32))
    cabin('Ridge', (0, 5.538, -.593), (.314, .262, 2.609), pink)
    cabin('Mast', (0, 6.052, -.776), (.103, 1.107, .109), wood)
    t('Pennant', (.01, 6.566, -.778), (.01, 6.032, -.778),
      (1.138, 6.273, -.778), 'FF3769', .106, 'Hut')
    cabin('Finial', (0, 6.606, -.776), (.201, .202, .217), yellow, (0, 0, 45))
