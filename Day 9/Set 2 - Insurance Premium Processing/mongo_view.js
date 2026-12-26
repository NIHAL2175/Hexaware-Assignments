use('day9_insurance');

db.customer_communications.insertMany([
 {communicationId:1,customerId:101,type:'Complaint',subject:'Premium deduction issue',status:'Unresolved',createdAt:new Date()},
 {communicationId:2,customerId:102,type:'Query',subject:'Policy document request',status:'Resolved',createdAt:new Date()},
 {communicationId:3,customerId:103,type:'Complaint',subject:'Claim follow-up',status:'Unresolved',createdAt:new Date()},
 {communicationId:4,customerId:101,type:'Complaint',subject:'Incorrect contact details',status:'Resolved',createdAt:new Date()}
], { ordered:false });

db.createView(
 'vw_unresolved_customer_complaints',
 'customer_communications',
 [
  { $match: { type: 'Complaint', status: 'Unresolved' } },
  { $project: { _id: 0, communicationId: 1, customerId: 1, subject: 1, createdAt: 1 } }
 ]
);

db.vw_unresolved_customer_complaints.find().sort({createdAt:-1});
