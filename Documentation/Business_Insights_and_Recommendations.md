# Business Insights and Recommendations: Maven Toys Retail Sales & Inventory Analysis

**Scope:** 829,262 sales transactions across 50 stores and 35 products, January 2022 to September 2023 (USD). Inventory is a single snapshot of 1,593 store–product rows.
**Method:** every figure below was calculated independently in Excel, SQL (PostgreSQL), Python (pandas) and Power BI, and all four tools returned identical results.
**Reading guide:** *Evidence* is calculated from the data. *Interpretation* is my reading of it. Statements marked **(hypothesis)** cannot be proven with this dataset and need further data.

## 1. Headline numbers

| Metric | Value |
|---|---|
| Total Units | 1,090,565 |
| Total Revenue | $14,444,572.35 |
| Total COGS | $10,430,543.35 |
| Total Gross Profit | $4,014,029.00 |
| Profit Margin (Gross Profit ÷ Revenue) | 27.79% |

Gross Profit is revenue minus cost of goods sold. It is not net profit, because operating expenses are not in the data.

## 2. Business insights

### Insight 1: Volume grew faster than profit, because profit per unit fell

**Evidence (January–September 2023 vs January–September 2022):**

| Metric | 2022 | 2023 | Change |
|---|---|---|---|
| Units | 384,415 | 541,073 | +40.75% |
| Revenue | $5,320,115.85 | $6,962,074.27 | +30.86% |
| Gross Profit | $1,572,037 | $1,824,242 | +16.04% |
| Profit Margin | 29.55% | 26.20% | −3.35 points |
| Average price per unit | $13.84 | $12.87 | −7.0% |
| Average cost per unit | $9.75 | $9.50 | −2.6% |
| Gross Profit per unit | $4.09 | $3.37 | −17.6% |

**Interpretation:** the business sold 40.75% more units, but each unit earned 17.6% less gross profit. If profit per unit had stayed at the 2022 level, January–September 2023 gross profit would have been about $2.21 million, roughly **$388,000 higher** than the $1.82 million actually earned. Each product has a single fixed price and cost in the data, so discounts cannot be observed. The change in average price and cost per unit therefore comes entirely from **product mix**: the business sold relatively more low-profit items.

**Where the margin went:** an approximate decomposition of the 3.35-point margin drop attributes about −1.55 points to shifts between categories (Art & Crafts revenue share rose from 9.61% to 25.84% while Electronics fell from 21.00% to 11.58%) and about −1.80 points to lower margins within categories, mostly Electronics (margin 48.08% → 40.56%).

### Insight 2: The 2023 profit growth came from three Art & Crafts products

**Evidence (January–September, change in Gross Profit 2023 vs 2022):**

| Product | Units 2022 → 2023 | Gross Profit change |
|---|---|---|
| Barrel O' Slime | 5,331 → 61,232 | +$111,802 |
| Magic Sand | 218 → 54,337 | +$108,238 |
| Etch A Sketch | n/a | +$96,270 |
| **Total of the three** | | **+$316,310** |

**Interpretation:** the three products added $316,310, which is more than the entire net increase of $252,205. The other 32 products together lost $64,105 (about 4.1% of 2022 gross profit). Growth is therefore concentrated and depends on a few items. Barrel O' Slime and Magic Sand each earn $2.00 gross profit per unit, so large unit volumes translate into modest profit. Magic Sand's margin is only 12.51%. Magic Sand sold 218 units in the first nine months of 2022 and over 54,000 in the same months of 2023, with first sales in July 2022 and a surge in November–December 2022. That pattern looks like a new product introduction **(hypothesis)**; the dataset has no launch dates to confirm it.

### Insight 3: Profit is highly concentrated, and the largest profit contributor is shrinking

**Evidence:**
- The top 5 products (Colorbuds, Action Figure, Lego Bricks, Deck Of Cards, Glass Marbles) generate **47.86%** of gross profit ($1,921,069 of $4,014,029). The 5 lowest-profit products contribute only 1.60%.
- **Colorbuds** alone contributes **20.80%** ($834,944) at a 53.37% margin and $8.00 profit per unit.
- Colorbuds monthly units fell from 8,110 (January 2022) to 2,594 (September 2023), a **68% decline**. In January–September terms, units dropped 53% (62,137 → 29,156), costing **$263,848** of gross profit. Action Figure, the second-largest profit contributor, also lost 29% of units (−$51,438).
- Colorbuds is fully stocked: 1,159 units, a stock row in all 50 stores, and no zero-stock rows.

**Interpretation:** the decline is not explained by stock-outs in the current snapshot, so the cause is more likely on the demand side **(hypothesis)**, for example shifting preferences, competing products or pricing. The data cannot identify which. Barrel O' Slime and Magic Sand together offset about 83% of the Colorbuds loss, and Etch A Sketch closes the gap, which shows how dependent the result is on a few products.

### Insight 4: Revenue and profit rankings differ by category

**Evidence (full period):**

| Category | Share of units | Share of revenue | Share of gross profit | Margin |
|---|---|---|---|---|
| Toys | 24.5% | 35.3% | 26.9% | 21.20% |
| Art & Crafts | 29.9% | 18.7% | 18.8% | 27.85% |
| Electronics | 12.3% | 15.6% | 24.95% | 44.57% |
| Games | 17.9% | 15.4% | 16.8% | 30.27% |
| Sports & Outdoors | 15.5% | 15.0% | 12.6% | 23.28% |

**Interpretation:** Toys is the largest category by revenue but the least profitable per dollar of sales. Within Toys, Lego Bricks has a 12.50% margin and contributes about 7.4% of gross profit. Electronics is the opposite: a small share of units (12.3%) produces a quarter of all gross profit. Ranking categories by revenue alone would hide this.

### Insight 5: Revenue peaked in March 2023 and weakened afterwards

**Evidence (monthly revenue):**

| Month | Revenue | vs March 2023 |
|---|---|---|
| Mar 2023 (peak) | $883,515.64 | n/a |
| Apr 2023 | $827,691.07 | −6.3% |
| Jul 2023 | $828,348.86 | −6.2% |
| Aug 2023 | $660,877.07 | −25.2% |
| Sep 2023 | $658,194.48 | −25.5% |

August fell 20.2% from July, and the decline appeared in **all five categories**: Toys −$61,223 (36.6% of the drop), Art & Crafts −$51,567 (30.8%), Sports & Outdoors −$30,168, Games −$20,515, Electronics −$3,998. Even so, August 2023 was still 35.0% above August 2022 ($489,423), which was the lowest month in the entire dataset.

**Interpretation:** the growth is real but the monthly trend softened after March 2023. Because the slowdown is spread across every category and August 2022 was also the weakest month of its year, a seasonal August dip is plausible **(hypothesis)**. Two Augusts are not enough to confirm a seasonal pattern, and the data ends in September 2023.

### Insight 6: Store location matters less than city and individual store

**Evidence:**
- Profit is spread fairly evenly across stores: the top 5 stores contribute 15.3% of gross profit (an equal share would be 10%), against 47.86% for the top 5 products.
- Gross profit per store by location: **Airport $126,016** (3 stores), Downtown $77,542 (29), Commercial $77,239 (12), Residential $76,731 (6). Company average: $80,281.
- The two best stores overall are Airport stores (Ciudad de Mexico 2: $169,856; Guadalajara 3: $121,571).
- Compared with the other stores in the same city, the Airport store earns **+72%** in Ciudad de Mexico, **+47%** in Guadalajara, but **−0.1%** in Monterrey.
- By city, Ciudad de Mexico leads at $116,390 per store, followed by Guadalajara ($92,233).

**Interpretation:** the Airport advantage is real in two of three cities but not universal, and with only three Airport stores it cannot be generalised. City size and store-level factors also matter. All stores opened before 2022, so the comparison is not distorted by partial years.

### Insight 7: Inventory is thin and unevenly distributed, and the data has gaps

**Evidence (snapshot):**
- Stock: 29,742 units worth **$300,209.58 at cost** and $410,240.58 at retail (potential margin 26.82%).
- At the average January–September 2023 sales pace, this equals about **15 days** of sales. The shortest estimated cover: Barrel O' Slime **5.7 days**, Dino Egg 6.5, Action Figure 8.0, Hot Wheels 5-Pack 9.7, Magic Sand 9.7.
- 77 of 1,593 inventory rows (**4.83%**) have zero stock, and 44 of them (57%) belong to just five products: Playfoam (26.53% of its rows), Hot Wheels 5-Pack (24.00%), Etch A Sketch (14.00%), Dino Egg and Mini Ping Pong Set (12.24% each). Toys and Art & Crafts account for 54 of the 77 zero-stock rows.
- Only 1,593 of 1,750 possible store–product combinations have a stock row. Of the 157 missing combinations, 41 had sales, and 23 of those were still selling in July–September 2023.

**Interpretation:** several fast-moving products carry very little stock relative to their sales, and some products are missing from many stores' stock. Because the data is one snapshot, these are **indicators of risk, not proof of lost sales or of stock build-up**, and stock turnover cannot be measured. The 23 active products with no stock record mean the stock totals above are a lower bound.

## 3. Recommendations

### Recommendation 1: Investigate the Colorbuds decline as the top profit priority
*Based on Insight 3.* Colorbuds earns $8.00 per unit and 20.8% of all gross profit, and its volume has fallen 68% since January 2022 even though it is fully stocked. Review demand-side causes: price versus competitors, product placement and promotion, and whether newer products are replacing it. As an illustration of the stakes (not a forecast), every 10% of the lost January–September volume recovered would be worth about **$26,000** of gross profit. The same review should cover Action Figure (−29% units).

### Recommendation 2: Replenish fast-selling, low-cover products and rebalance store distribution
*Based on Insight 7.* Prioritise Barrel O' Slime, Dino Egg, Action Figure, Hot Wheels 5-Pack and Magic Sand (estimated cover under 10 days), and fix uneven availability for Playfoam, Hot Wheels 5-Pack and Etch A Sketch (zero stock in 14–27% of stores that carry them). Dino Egg and Hot Wheels 5-Pack show both warning signs at once. Replenishment lead times are not in the data, so order quantities should be set with supply information.

### Recommendation 3: Manage growth by profit per unit, not only by volume
*Based on Insights 1, 2 and 4.* Add gross profit per unit and margin by product to regular reporting. Favour assortment and promotion of items with strong profit per unit (for example Electronics at 44.57% margin) and review low-margin, high-volume items such as Magic Sand (12.51% margin, $2.00 per unit) and Lego Bricks (12.50%). Holding 2022 profit per unit would have added roughly $388,000 of gross profit in January–September 2023.

### Recommendation 4: Complete the inventory records and keep stock history
*Based on Insight 7.* Add stock rows for the 23 store–product combinations that are still selling but have no record, and start storing periodic snapshots. With history, stock turnover and stock build-up can be measured properly, which is not possible with a single snapshot.

### Recommendation 5: Monitor the post-March slowdown and test for seasonality before acting on it
*Based on Insight 5.* Track monthly revenue by category through at least the next August–September period. If the dip repeats, plan inventory and promotions around it. Until then, treat the August 2023 decline as an unconfirmed pattern, since it is spread across all categories and August 2022 was also weak.

## 4. Limitations

1. Gross profit excludes operating expenses, so it is not net profit.
2. Each product has one fixed price and cost, so discounts and price changes cannot be observed.
3. Inventory is one snapshot with no movement history. Turnover, stock build-up and lost sales cannot be measured, and the 41 store–product combinations that sold without a stock row mean stock totals are a lower bound.
4. 2023 covers January to September only, so year-over-year comparisons use the same nine months. October–December 2022 had higher volumes and is excluded from those comparisons.
5. Estimated stock cover uses the average January–September 2023 sales pace; recent months for some products were lower, so the estimates are conservative.
6. Airport results rest on three stores.

## 5. Cross-tool validation

| Metric | Excel | SQL | Python | Power BI |
|---|---|---|---|---|
| Total Units | 1,090,565 | 1,090,565 | 1,090,565 | 1,090,565 |
| Total Revenue | $14,444,572.35 | $14,444,572.35 | $14,444,572.35 | $14,444,572.35 |
| Total COGS | $10,430,543.35 | $10,430,543.35 | $10,430,543.35 | $10,430,543.35 |
| Total Gross Profit | $4,014,029.00 | $4,014,029.00 | $4,014,029.00 | $4,014,029.00 |
| Profit Margin | 27.79% | 27.79% | 27.79% | 27.79% |
| Stock units | 29,742 | 29,742 | 29,742 | 29,742 |
| Inventory value at cost | $300,209.58 | $300,209.58 | $300,209.58 | $300,209.58 |
