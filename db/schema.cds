namespace purchase;


entity Employees {

    key ID : UUID;
    name : String;
    email : String;
    role : String;

}


entity PurchaseRequests {

    key ID : UUID;

    requester : Association to Employees;

    department : String;

    status : String default 'Created';

    createdAt : Date;

    items : Composition of many PurchaseItems
            on items.request = $self;

}


entity PurchaseItems {

    key ID : UUID;

    product : String;

    quantity : Integer;

    price : Decimal;

    request : Association to PurchaseRequests;

}