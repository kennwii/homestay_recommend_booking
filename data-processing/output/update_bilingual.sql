-- 双语标注: title, district_text, address_detail
SET NAMES utf8mb4;

-- title: 先截断超长标题，再追加英文城市名
-- 截断到 240 字符（为 (CityName) 留 15 字符空间）
UPDATE homestays SET title = LEFT(title, 240)
  WHERE CHAR_LENGTH(title) > 240;

UPDATE homestays SET title = CONCAT(title, ' (Bangkok)') WHERE city_text LIKE '%Bangkok%' AND title NOT LIKE '%(Bangkok)%';
UPDATE homestays SET title = CONCAT(title, ' (Tokyo)') WHERE city_text LIKE '%Tokyo%' AND title NOT LIKE '%(Tokyo)%';
UPDATE homestays SET title = CONCAT(title, ' (Osaka)') WHERE city_text LIKE '%Osaka%' AND title NOT LIKE '%(Osaka)%';
UPDATE homestays SET title = CONCAT(title, ' (Kyoto)') WHERE city_text LIKE '%Kyoto%' AND title NOT LIKE '%(Kyoto)%';
UPDATE homestays SET title = CONCAT(title, ' (Seoul)') WHERE city_text LIKE '%Seoul%' AND title NOT LIKE '%(Seoul)%';
UPDATE homestays SET title = CONCAT(title, ' (Busan)') WHERE city_text LIKE '%Busan%' AND title NOT LIKE '%(Busan)%';
UPDATE homestays SET title = CONCAT(title, ' (Jeju)') WHERE city_text LIKE '%Jeju%' AND title NOT LIKE '%(Jeju)%';
UPDATE homestays SET title = CONCAT(title, ' (Taipei)') WHERE city_text LIKE '%Taipei%' AND title NOT LIKE '%(Taipei)%';
UPDATE homestays SET title = CONCAT(title, ' (Chiang Mai)') WHERE city_text LIKE '%Chiang Mai%' AND title NOT LIKE '%(Chiang Mai)%';
UPDATE homestays SET title = CONCAT(title, ' (Ho Chi Minh City)') WHERE city_text LIKE '%Ho Chi Minh City%' AND title NOT LIKE '%(Ho Chi Minh City)%';
UPDATE homestays SET title = CONCAT(title, ' (Hanoi)') WHERE city_text LIKE '%Hanoi%' AND title NOT LIKE '%(Hanoi)%';
UPDATE homestays SET title = CONCAT(title, ' (Da Nang)') WHERE city_text LIKE '%Da Nang%' AND title NOT LIKE '%(Da Nang)%';
UPDATE homestays SET title = CONCAT(title, ' (Kuala Lumpur)') WHERE city_text LIKE '%Kuala Lumpur%' AND title NOT LIKE '%(Kuala Lumpur)%';
UPDATE homestays SET title = CONCAT(title, ' (Mumbai)') WHERE city_text LIKE '%Mumbai%' AND title NOT LIKE '%(Mumbai)%';
UPDATE homestays SET title = CONCAT(title, ' (New Delhi)') WHERE city_text LIKE '%New Delhi%' AND title NOT LIKE '%(New Delhi)%';
UPDATE homestays SET title = CONCAT(title, ' (Sydney)') WHERE city_text LIKE '%Sydney%' AND title NOT LIKE '%(Sydney)%';
UPDATE homestays SET title = CONCAT(title, ' (Queenstown)') WHERE city_text LIKE '%Queenstown%' AND title NOT LIKE '%(Queenstown)%';

-- district_text
UPDATE homestays SET district_text = CONCAT(district_text, ' (Bangkok)') WHERE city_text LIKE '%Bangkok%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Bangkok)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Tokyo)') WHERE city_text LIKE '%Tokyo%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Tokyo)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Osaka)') WHERE city_text LIKE '%Osaka%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Osaka)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Kyoto)') WHERE city_text LIKE '%Kyoto%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Kyoto)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Seoul)') WHERE city_text LIKE '%Seoul%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Seoul)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Busan)') WHERE city_text LIKE '%Busan%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Busan)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Jeju)') WHERE city_text LIKE '%Jeju%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Jeju)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Taipei)') WHERE city_text LIKE '%Taipei%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Taipei)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Chiang Mai)') WHERE city_text LIKE '%Chiang Mai%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Chiang Mai)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Ho Chi Minh City)') WHERE city_text LIKE '%Ho Chi Minh City%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Ho Chi Minh City)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Hanoi)') WHERE city_text LIKE '%Hanoi%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Hanoi)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Da Nang)') WHERE city_text LIKE '%Da Nang%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Da Nang)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Kuala Lumpur)') WHERE city_text LIKE '%Kuala Lumpur%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Kuala Lumpur)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Mumbai)') WHERE city_text LIKE '%Mumbai%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Mumbai)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (New Delhi)') WHERE city_text LIKE '%New Delhi%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(New Delhi)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Sydney)') WHERE city_text LIKE '%Sydney%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Sydney)%';
UPDATE homestays SET district_text = CONCAT(district_text, ' (Queenstown)') WHERE city_text LIKE '%Queenstown%' AND district_text IS NOT NULL AND district_text != '' AND district_text NOT LIKE '%(Queenstown)%';

-- address_detail
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Bangkok)') WHERE city_text LIKE '%Bangkok%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Bangkok)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Tokyo)') WHERE city_text LIKE '%Tokyo%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Tokyo)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Osaka)') WHERE city_text LIKE '%Osaka%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Osaka)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Kyoto)') WHERE city_text LIKE '%Kyoto%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Kyoto)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Seoul)') WHERE city_text LIKE '%Seoul%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Seoul)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Busan)') WHERE city_text LIKE '%Busan%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Busan)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Jeju)') WHERE city_text LIKE '%Jeju%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Jeju)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Taipei)') WHERE city_text LIKE '%Taipei%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Taipei)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Chiang Mai)') WHERE city_text LIKE '%Chiang Mai%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Chiang Mai)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Ho Chi Minh City)') WHERE city_text LIKE '%Ho Chi Minh City%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Ho Chi Minh City)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Hanoi)') WHERE city_text LIKE '%Hanoi%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Hanoi)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Da Nang)') WHERE city_text LIKE '%Da Nang%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Da Nang)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Kuala Lumpur)') WHERE city_text LIKE '%Kuala Lumpur%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Kuala Lumpur)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Mumbai)') WHERE city_text LIKE '%Mumbai%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Mumbai)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (New Delhi)') WHERE city_text LIKE '%New Delhi%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(New Delhi)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Sydney)') WHERE city_text LIKE '%Sydney%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Sydney)%';
UPDATE homestays SET address_detail = CONCAT(address_detail, ' (Queenstown)') WHERE city_text LIKE '%Queenstown%' AND address_detail IS NOT NULL AND address_detail != '' AND address_detail NOT LIKE '%(Queenstown)%';
