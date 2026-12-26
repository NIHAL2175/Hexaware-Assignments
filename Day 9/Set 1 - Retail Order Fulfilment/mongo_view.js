use('day9_retail_fulfilment');

if (db.orders.countDocuments() === 0) {
  db.orders.insertMany([
    { orderNo: 1001, customer: 'Anu', status: 'Pending', total: 2150 },
    { orderNo: 1002, customer: 'Kavin', status: 'Shipped', total: 7500 },
    { orderNo: 1003, customer: 'Anu', status: 'Pending', total: 850 },
    { orderNo: 1004, customer: 'Mira', status: 'Delivered', total: 1250 }
  ]);
}

if (db.getCollectionInfos({ name: 'order_status_counts' }).length > 0) {
  db.order_status_counts.drop();
}

db.createView(
  'order_status_counts',
  'orders',
  [
    {
      $group: {
        _id: '$status',
        orderCount: { $sum: 1 },
        totalOrderValue: { $sum: '$total' }
      }
    },
    {
      $project: {
        _id: 0,
        orderStatus: '$_id',
        orderCount: 1,
        totalOrderValue: 1
      }
    },
    { $sort: { orderStatus: 1 } }
  ]
);

db.order_status_counts.find().pretty();
