# Sample Output - mart_product_performance

| cake_name | units_sold | distinct_orders | operational_revenue | snapshot_revenue | gross_margin | waste_cost | waste_adjusted_margin | revenue_rank | waste_adjusted_margin_rank | margin_rank_gap | rank_movement | rank_movement_label | has_rank_inversion | action_flag |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Birthday Classic | 5 | 2 | 225.0 | 405.0 | 283.23 | 32.75 | 250.48 | 1 | 4 | 3 | -3 | margin_weaker_than_revenue_suggests | 1 | review |
| Wedding Rose | 2 | 1 | 190.0 | 190.0 | 134.94 | 0.0 | 134.94 | 2 | 2 | 0 | 0 | ranks_aligned | 0 | stable |
| Luxury Chocolate | 2 | 1 | 76.0 | 76.0 | 50.02 | 0.0 | 50.02 | 3 | 3 | 0 | 0 | ranks_aligned | 0 | stable |
| Lemon Poppy | 2 | 1 | 56.0 | 56.0 | 46.6 | 1.4 | 45.2 | 4 | 1 | -3 | 3 | margin_stronger_than_revenue_suggests | 0 | promote |
