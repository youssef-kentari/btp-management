using purchase from '../db/schema';


service PurchaseService {


entity Employees 
as projection on purchase.Employees;


entity PurchaseRequests
as projection on purchase.PurchaseRequests;


entity PurchaseItems
as projection on purchase.PurchaseItems;


}