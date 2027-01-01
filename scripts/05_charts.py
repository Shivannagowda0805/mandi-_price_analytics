"""Step 7: build charts from the result CSVs (run inside container or on host)."""
import pandas as pd, matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
R = "/project/results/"
def load(n): return pd.read_csv(R + n, header=0)
MONTHS = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"]

# 1. average price per crop
d = load("q1_top_crops.csv").sort_values("avg_modal")
plt.figure(figsize=(8,4.5)); plt.barh(d.commodity, d.avg_modal, color="#2a7f62")
plt.xlabel("Average modal price (Rs/quintal)"); plt.title("Average price by crop"); plt.tight_layout()
plt.savefig(R + "chart1_avg_price.png", dpi=150); plt.close()

# 2. volatility (CV)
d = load("q2_volatility.csv").sort_values("cv_percent")
plt.figure(figsize=(8,4.5)); plt.barh(d.commodity, d.cv_percent, color="#c4562b")
plt.xlabel("Coefficient of variation (%)"); plt.title("Price volatility by crop (higher = riskier)"); plt.tight_layout()
plt.savefig(R + "chart2_volatility.png", dpi=150); plt.close()

# 3. monthly trend, indexed to each crop's own mean so crops are comparable
d = load("q4_monthly.csv")
d["index"] = d.avg_modal / d.groupby("commodity").avg_modal.transform("mean") * 100
plt.figure(figsize=(9,5))
for c, g in d.groupby("commodity"): plt.plot(g.month_no, g["index"], marker="o", label=c)
plt.xticks(range(1,13), MONTHS); plt.axhline(100, color="grey", lw=0.8, ls="--")
plt.ylabel("Price index (crop mean = 100)"); plt.title("Seasonal price pattern"); plt.legend(ncol=2, fontsize=8)
plt.tight_layout(); plt.savefig(R + "chart3_monthly.png", dpi=150); plt.close()

# 4. yearly trend
d = load("q6_yearly.csv"); p = d.pivot(index="yr", columns="commodity", values="avg_modal")
if len(p.dropna()) > 1: p.plot(marker="o", figsize=(9,5)); plt.ylabel("Avg modal price (Rs/quintal)"); plt.xticks(p.index)
plt.title("Year-wise price trend"); plt.tight_layout(); plt.savefig(R + "chart4_yearly.png", dpi=150); plt.close()

# 5. performance comparison
p = pd.read_csv(R + "performance.csv").groupby(["query","table"]).seconds.mean().unstack()
p.plot(kind="bar", figsize=(9,5), color=["#2a7f62","#999999"])
plt.ylabel("Avg execution time (s)"); plt.title("Query time: text table vs partitioned/bucketed RCFile")
plt.xticks(rotation=15); plt.tight_layout(); plt.savefig(R + "chart5_performance.png", dpi=150); plt.close()
print("charts saved in", R)
