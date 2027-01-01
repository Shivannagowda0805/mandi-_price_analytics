"""Generate a synthetic Karnataka mandi CSV in the same format as data.gov.in.
Use ONLY if you cannot download the real file. Includes dirty rows so Pig cleaning has work to do."""
import csv, random, datetime as dt
random.seed(42)
DISTRICTS = {
 "Bangalore": ["Bangalore", "Yeshwanthpur"], "Belgaum": ["Belgaum", "Gokak"],
 "Dharwad": ["Hubli", "Dharwad"], "Gulbarga": ["Kalaburagi", "Jewargi"],
 "Mysore": ["Mysore", "Nanjangud"], "Davangere": ["Davangere", "Harihar"],
 "Raichur": ["Raichur", "Sindhanur"], "Bellary": ["Bellary", "Hospet"],
 "Hassan": ["Hassan", "Arsikere"], "Tumkur": ["Tumkur", "Sira"],
 "Chitradurga": ["Chitradurga", "Challakere"], "Shimoga": ["Shimoga", "Bhadravathi"],
}
# commodity: (variety, base Rs/quintal, volatility, peak month)
CROPS = {
 "Tomato": ("Local", 1800, 0.45, 12), "Onion": ("Onion", 1500, 0.35, 10),
 "Potato": ("Potato", 2200, 0.15, 3), "Maize": ("Hybrid", 2000, 0.08, 6),
 "Ragi": ("Ragi", 3200, 0.10, 5), "Groundnut": ("Bold", 5500, 0.12, 8),
 "Cotton": ("H-4", 6500, 0.10, 11), "Banana": ("Other", 2800, 0.20, 4),
}
start, end = dt.date(2021, 1, 1), dt.date(2024, 12, 31)
days = (end - start).days
rows = []
for _ in range(200000):
    d = start + dt.timedelta(days=random.randint(0, days))
    dist = random.choice(list(DISTRICTS)); mkt = random.choice(DISTRICTS[dist])
    crop = random.choice(list(CROPS)); var, base, vol, peak = CROPS[crop]
    season = 1 + 0.25 * (1 if abs(d.month - peak) <= 1 else -0.1)
    modal = max(100, base * season * (1 + random.gauss(0, vol)))
    mn = modal * random.uniform(0.80, 0.95); mx = modal * random.uniform(1.05, 1.20)
    rows.append(["Karnataka", dist, mkt, crop, var, "FAQ", d.strftime("%d/%m/%Y"),
                 round(mn), round(mx), round(modal)])
# dirty rows
for _ in range(3000): r = random.choice(rows)[:]; r[0] = "Maharashtra"; rows.append(r)
for _ in range(3000): r = random.choice(rows)[:]; r[random.choice([7, 8, 9])] = 0; rows.append(r)
for _ in range(1500): r = random.choice(rows)[:]; r[9] = ""; rows.append(r)
rows += random.sample(rows, 2000)  # duplicates
random.shuffle(rows)
with open("/project/data/karnataka_mandi.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["State","District","Market","Commodity","Variety","Grade","Arrival_Date","Min_Price","Max_Price","Modal_Price"])
    w.writerows(rows)
print("rows written:", len(rows))
