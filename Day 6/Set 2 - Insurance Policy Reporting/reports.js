use('InsuranceMongo');
db.claims.drop();
db.claims.insertMany([
 {claimId:1,policyId:202,status:'Settled',claimAmount:20000,settlementDays:12,damageCategory:'Accident',claimDate:ISODate('2026-02-15')},
 {claimId:2,policyId:205,status:'Approved',claimAmount:5000,settlementDays:20,damageCategory:'Collision',claimDate:ISODate('2026-05-20')},
 {claimId:3,policyId:204,status:'Pending',claimAmount:1500,settlementDays:null,damageCategory:'Baggage',claimDate:ISODate('2026-06-10')},
 {claimId:4,policyId:201,status:'Settled',claimAmount:4000,settlementDays:8,damageCategory:'Medical',claimDate:ISODate('2026-07-15')},
 {claimId:5,policyId:203,status:'Rejected',claimAmount:0,settlementDays:5,damageCategory:'Medical',claimDate:ISODate('2026-08-01')}
]);

db.claims.aggregate([{$group:{_id:'$status',claimCount:{$sum:1},totalClaimAmount:{$sum:'$claimAmount'}}},{$sort:{claimCount:-1}}]);

db.claims.aggregate([{$match:{settlementDays:{$ne:null}}},{$group:{_id:null,averageSettlementDays:{$avg:'$settlementDays'}}}]);

db.claims.aggregate([{$group:{_id:'$damageCategory',claims:{$sum:1},amount:{$sum:'$claimAmount'}}},{$sort:{claims:-1,amount:-1}},{$limit:3}]);
