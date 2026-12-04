# --- Station (9021)
curl -G localhost:9021/CreateStation --data-urlencode 'station={"ID":"shanghai","Name":"Shanghai","StayTime":10}'
curl -G localhost:9021/CreateStation --data-urlencode 'station={"ID":"beijing","Name":"Beijing","StayTime":5}'
curl -G localhost:9021/Exists        --data-urlencode name=Shanghai
curl -G localhost:9021/FindID        --data-urlencode name=Beijing
curl -G localhost:9021/FindByIDs     --data-urlencode 'ids=["shanghai","beijing"]'

# --- Train (9025)
curl -G localhost:9025/Create --data-urlencode 'ttype={"ID":"G1","Name":"GaoTieOne","EconomyClass":100,"ComfortClass":50,"AvgSpeed":250}'
curl -G localhost:9025/AllTrains
curl -G localhost:9025/RetrieveByName --data-urlencode name=GaoTieOne

# --- Route (9019): StationList and DistanceList must have the same count
curl -G localhost:9019/CreateAndModify --data-urlencode 'info={"ID":"","StartStation":"Shanghai","EndStation":"Beijing","StationList":"Shanghai,Nanjing,Beijing","DistanceList":"0,300,1200"}'
curl -G localhost:9019/GetAllRoutes
curl -G localhost:9019/GetRouteByStartAndEnd --data-urlencode start=Shanghai --data-urlencode end=Beijing

# --- Price (9017): use the route ID returned above
curl -G localhost:9017/CreateNewPriceConfig --data-urlencode 'config={"ID":"p1","TrainType":"GaoTieOne","RouteID":"<ROUTE_ID>","BasicPriceRate":0.38,"FirstClassPriceRate":1.0}'
curl -G localhost:9017/FindByRouteIDAndTrainType --data-urlencode routeID=<ROUTE_ID> --data-urlencode trainType=GaoTieOne
curl -G localhost:9017/FindByRouteIDsAndTrainTypes --data-urlencode 'rtsAndTypes=["<ROUTE_ID>:GaoTieOne"]'

# --- Consign price (9007)
curl -G localhost:9007/CreateAndModifyPriceConfig --data-urlencode 'priceConfig={"ID":"cp","InitialWeight":1,"InitialPrice":8,"WithinPrice":2,"BeyondPrice":4}'
curl -G localhost:9007/GetPriceByWeightAndRegion --data-urlencode weight=5 --data-urlencode isWithinRegion=true   # 8+(5-1)*2 = 16

# --- User (9029) and Contacts (9009)
curl -G localhost:9029/SaveUser --data-urlencode 'user={"UserID":"u1","Username":"alice","Password":"pw","Gender":1,"DocumentType":1,"DocumentNum":"X123","Email":"a@x.com"}'
curl -G localhost:9029/FindByUsername --data-urlencode username=alice
curl -G localhost:9009/CreateContacts --data-urlencode 'c={"ID":"c1","AccountID":"u1","Name":"Alice","DocumentType":1,"DocumentNumber":"X123","PhoneNumber":"123"}'
curl -G localhost:9009/FindContactsByAccountId --data-urlencode id=u1

# --- Assurance (9003): typeindex must be 1
curl -G localhost:9003/GetAllAssuranceTypes
curl -G localhost:9003/Create --data-urlencode typeindex=1 --data-urlencode orderId=o1
curl -G localhost:9003/FindAssuranceByOrderId --data-urlencode orderId=o1

# --- Payment (9015): Price is a string
curl -G localhost:9015/InitPayment --data-urlencode 'payment={"ID":"pay1","OrderID":"o1","UserID":"u1","Price":"100.0"}'
curl -G localhost:9015/AddMoney    --data-urlencode 'payment={"UserID":"u1","Price":"50.0"}'
curl -G localhost:9015/Query

# --- Config (9005)
curl -G localhost:9005/Create --data-urlencode 'conf={"Name":"DirectTicketAllocationProportion","Value":"0.5","Description":"share"}'
curl -G localhost:9005/FindAll

# --- Food (9023, 9027)
curl -G localhost:9023/CreateFoodStore --data-urlencode 'store={"ID":"s1","StationName":"Shanghai","StoreName":"KFC","Telephone":"1","BusinessTime":"8-22","DeliveryFee":3,"Foods":[{"Name":"Burger","Price":5}]}'
curl -G localhost:9023/ListFoodStoresByStationName --data-urlencode station=Shanghai
curl -G localhost:9027/CreateTrainFood --data-urlencode 'tf={"ID":"tf1","TripID":"G1234","Foods":[{"Name":"Noodles","Price":7}]}'
curl -G localhost:9027/ListTrainFoodByTripID --data-urlencode tripid=G1234

# --- News (9014)
curl -G localhost:9014/Hello --data-urlencode val=x