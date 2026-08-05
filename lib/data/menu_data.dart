import '../models/food_item.dart';

final List<FoodItem> savoryMenu = [
  FoodItem(
    name: 'Avocado Toast',
    price: 149,
    imageUrl:
        'https://images.unsplash.com/photo-1541519227354-08fa5d50c44d?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Croissant Sandwich',
    price: 129,
    imageUrl:
        'https://images.unsplash.com/photo-1639088705893-e2fe5972a343?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Truffle Mushroom Toast',
    price: 159,
    imageUrl:
        'https://images.unsplash.com/photo-1612827788868-c8632040ab64?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Smoked Salmon Bagel',
    price: 179,
    imageUrl:
        'https://images.unsplash.com/photo-1627308595216-439c00ade0fe?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Beef Bacon Panini',
    price: 145,
    imageUrl:
        'https://images.unsplash.com/photo-1528736235302-52922df5c122?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Quiche Lorraine',
    price: 135,
    imageUrl:
        'https://images.unsplash.com/photo-1490556278693-b666672547a1?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Eggs Benedict',
    price: 165,
    imageUrl:
        'https://images.unsplash.com/photo-1616866866413-0ee9e3f7fbd2?auto=format&fit=crop&w=400&q=80',
  ),
];

final List<FoodItem> dessertMenu = [
  FoodItem(
    name: 'Basque Burnt Cheesecake',
    price: 119,
    // เดิม photo-1633511090164-... โหลดไม่ขึ้น (404) เปลี่ยนเป็นรูปเค้กหน้าไหม้สไตล์บาสก์ที่ยืนยันแล้วว่าโหลดได้จริง
    imageUrl:
        'https://images.unsplash.com/photo-1524351199678-941a58a3df50?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Tiramisu Classico',
    price: 129,
    imageUrl:
        'https://images.unsplash.com/photo-1571115177098-24ec42ed204d?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Butter Croissant',
    price: 65,
    imageUrl:
        'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Cinnamon Roll',
    price: 79,
    imageUrl:
        'https://images.unsplash.com/photo-1509365465985-25d11c17e812?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Chocolate Lava Cake',
    price: 135,
    imageUrl:
        'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Affogato',
    price: 99,
    // เดิม photo-1594631252845-... โหลดไม่ขึ้น (404) เปลี่ยนเป็นรูปกาแฟเอสเปรสโซราดไอศกรีมที่ยืนยันแล้วว่าโหลดได้จริง
    imageUrl:
        'https://images.unsplash.com/photo-1594631661960-34762327295a?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Macaron Set (4 ชิ้น)',
    price: 149,
    imageUrl:
        'https://images.unsplash.com/photo-1569864358642-9d1684040f43?auto=format&fit=crop&w=400&q=80',
  ),
];

final List<FoodItem> drinkMenu = [
  FoodItem(
    name: 'Signature Espresso',
    price: 65,
    imageUrl:
        'https://images.unsplash.com/photo-1510707577719-ae7c14805e3a?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Flat White',
    price: 85,
    imageUrl:
        'https://images.unsplash.com/photo-1577968897966-3d4325b36b61?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Spanish Latte',
    price: 95,
    imageUrl:
        'https://images.unsplash.com/photo-1541167760496-1628856ab772?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Cold Brew',
    price: 90,
    // เดิม photo-1517701604596-... โหลดไม่ขึ้น (404) เปลี่ยนเป็นรูปโคลด์บรูว์แก้วใสที่ยืนยันแล้วว่าโหลดได้จริง
    imageUrl:
        'https://images.unsplash.com/photo-1558122104-355edad709f6?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Honey Cinnamon Latte',
    price: 105,
    imageUrl:
        'https://images.unsplash.com/photo-1512568400610-62da28bc8a13?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Matcha Latte',
    price: 95,
    imageUrl:
        'https://images.unsplash.com/photo-1515823662972-da6a2e4d3002?auto=format&fit=crop&w=400&q=80',
  ),
  FoodItem(
    name: 'Mocha Affogato Style',
    price: 110,
    imageUrl:
        'https://images.unsplash.com/photo-1572442388796-11668a67e53d?auto=format&fit=crop&w=400&q=80',
  ),
];

const String shopLogoUrl =
    'https://images.unsplash.com/photo-1745066114191-004e89b8aade?auto=format&fit=crop&w=400&q=80';
const String shopName = 'ICT-Cafe';
const String shopAddress = '99 ตำบลกำแพงแสน อำเภอกำแพงแสน จังหวัดนครปฐม 73140';
const String shopOpenHours = 'เปิดทุกวัน 08:00 - 20:00 น.';
const String shopContact =
    'โทร. 034-123-456  |  Line: @ictcafe  |  FB: ICT-Cafe';
