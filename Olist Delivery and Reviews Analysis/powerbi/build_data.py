"""Build the two CSV files the Power BI report reads.

Needs data/order_summary.csv (see README) and the Olist source CSVs.
Run from any folder: python3 powerbi/build_data.py
"""
from pathlib import Path
import collections, csv, datetime

DATA = Path(__file__).resolve().parents[1] / 'data'

def csvread(name):
    with (DATA / name).open(newline='', encoding='utf-8-sig') as f:
        return list(csv.DictReader(f))

# Derive the exact diagnostic cohorts once and package the minimal data needed to refresh.
summary=csvread('order_summary.csv')
products={r['product_id']:r['product_category_name'] for r in csvread('olist_products_dataset.csv')}
trans={r['product_category_name']:r['product_category_name_english'] for r in csvread('product_category_name_translation.csv')}
cats=collections.defaultdict(set)
for r in csvread('olist_order_items_dataset.csv'):
    c=products.get(r['product_id'],'');cats[r['order_id']].add(trans.get(c,c) or 'unknown')
records=[]
for raw in summary:
    r={k:v for k,v in raw.items() if k!='customer_unique_id'}
    dt=datetime.datetime.fromisoformat
    purchase,delivery,estimate=dt(r['purchased_at']),dt(r['delivered_at']),dt(r['estimated_delivery_date'])
    carrier=dt(r['handed_to_carrier_at']) if r['handed_to_carrier_at'] else None
    valid=carrier is not None and purchase<=carrier<=delivery
    pv=purchase.date()<=estimate.date() and purchase<=delivery
    r.update(stage_valid=int(valid),promise_valid=int(pv),
        days_to_handover=round((carrier-purchase).total_seconds()/86400,6) if valid else '',
        days_in_transit=round((delivery-carrier).total_seconds()/86400,6) if valid else '',
        promised_days=(estimate.date()-purchase.date()).days if pv else '',
        actual_days=(delivery.date()-purchase.date()).days if pv else '',
        promise_gap=(delivery.date()-estimate.date()).days if pv else '',
        delivery_status='Late' if r['is_late']=='1' else 'On time or early',
        delivery_order=1 if r['is_late']=='1' else 0)
    records.append(r)
with (DATA/'orders.csv').open('w',newline='') as f:
    w=csv.DictWriter(f,fieldnames=list(records[0]));w.writeheader();w.writerows(records)
with (DATA/'order_categories.csv').open('w',newline='') as f:
    w=csv.writer(f);w.writerow(['order_id','category'])
    for r in summary:
        for c in sorted(cats[r['order_id']]):w.writerow([r['order_id'],c.replace('_',' ')])

print(f'Wrote {len(records):,} orders to {DATA}')
