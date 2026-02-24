# 📅 Date — 20-02-2026  
## API JSON Format

---

## 📝 Message Response

- Message response should be proper.
- Remove unwanted metadata from response.
- Response should not be null.

---

# 🚛 Create Trip API Format

## Requirement

In this API, unwanted metadata is showing in the response.  
Remove those fields and ensure the response is not null.

---

## 📌 Request Body

```json
{
  "vehicleType": "Pick-up Truck",
  "currency": "INR",
  "bidAmount": 550,
  "pickupLocation": {
    "location": "Vijay Nagar, Indore, Madhya Pradesh",
    "coordinates": [
      75.8937,
      22.7533
    ],
    "name": "Rajesh Kumar",
    "phoneNumber": "+919876543210",
    "date": "2026-02-17",
    "time": "08:46 PM"
  },
  "deliveryLocation": [
    {
      "location": "Palasia, Indore, Madhya Pradesh",
      "coordinates": [
        75.8839,
        22.7244
      ],
      "name": "Amit Sharma",
      "phoneNumber": "+919876543211",
      "orderTypeId": "",
      "approximateWeight": 25.0,
      "dimensions": {
        "length": 120,
        "width": 60,
        "height": 45
      },
      "productDescription": "Sofa set"
    }
  ]
}
```


## 📦 Order Type API Format

```json
{
  "status": "success",
  "data": [
    {
      "_id": "699440b058320aa255e45725",
      "label": "Liquid Product"
    },
    {
      "_id": "699440b058320aa255e45726",
      "label": "Physical Product"
    },
    {
      "_id": "699440b058320aa255e45727",
      "label": "Fragile Product"
    },
    {
      "_id": "699440b058320aa255e45728",
      "label": "Other Product"
    }
  ],
  "message": "Order types fetched successfully"
}
```



## 🚚 Get Truck Type API Format

```json
{
  "status": "success",
  "data": [
    {
      "_id": "698475fcfc57fb50b5626533",
      "name": "LORRY",
      "imagePath": "https://prime-services-prod.shahen-sa.com/public/trucks/10021.png",
      "truckDetails": []
    },
    {
      "_id": "698475fcfc57fb50b5626530",
      "name": "TRAILA",
      "imagePath": "https://prod-shahen.s3-us-west-2.amazonaws.com/trucks/10037.png",
      "truckDetails": [
        {
          "_id": "6984802efc57fb50b562653f",
          "name": "SHORT SIDES",
          "maximumLoad": "25 ton",
          "size": "from 12m to 13.5m",
          "imagePath": "https://prime-services-prod.shahen-sa.com/public/trucks/10038.png"
        }
      ],
      "message": "Truck sizes and types fetched successfully"
    }
  ]
}























