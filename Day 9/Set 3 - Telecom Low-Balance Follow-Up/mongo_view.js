use('day9_telecom');

db.notification_log.insertMany([
 {notificationId:1,subscriberId:201,message:'Balance is low',isRead:false,createdAt:new Date()},
 {notificationId:2,subscriberId:201,message:'Recharge reminder',isRead:true,createdAt:new Date()},
 {notificationId:3,subscriberId:202,message:'Balance is low',isRead:false,createdAt:new Date()},
 {notificationId:4,subscriberId:202,message:'Plan expiry reminder',isRead:false,createdAt:new Date()},
 {notificationId:5,subscriberId:203,message:'Recharge successful',isRead:true,createdAt:new Date()}
], { ordered:false });

db.createView(
 'vw_unread_notification_count',
 'notification_log',
 [
  { $match: { isRead: false } },
  { $group: { _id: '$subscriberId', unreadCount: { $sum: 1 } } },
  { $project: { _id: 0, subscriberId: '$_id', unreadCount: 1 } },
  { $sort: { subscriberId: 1 } }
 ]
);

db.vw_unread_notification_count.find();
