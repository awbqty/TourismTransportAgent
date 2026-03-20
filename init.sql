贵阳市 青岩古镇、甲秀楼、黔灵山公园、天河潭、高坡云顶滑雪场
遵义市 遵义会议会址、赤水丹霞、赤水古镇、茅台镇、湄潭茶海
六盘水市  玉舍滑雪场、梅花山滑雪场、百车河、哒啦仙谷
安顺市 黄果树瀑布、龙宫、天龙屯堡、旧州古镇
毕节市 百里杜鹃、织金洞、九洞天、化屋村
铜仁市 梵净山、中南门历史文化旅游区、九龙洞、石阡温泉
黔东南州  西江千户苗寨、肇兴侗寨、镇远古城、下司古镇
黔南州 荔波小七孔、中国天眼景区、都匀秦汉影视城
黔西南州  万峰林、马岭河峡谷、北盘江大峡谷、贞丰三岔河


// =============== STEP 1: 创建标准化通行方式（一次性） ===============
CREATE (tm_bus:TransportMode {mode_id: 'bus', name: '公交', avg_speed_kmh: 30});
CREATE (tm_car:TransportMode {mode_id: 'car', name: '自驾', avg_speed_kmh: 60});
CREATE (tm_walk:TransportMode {mode_id: 'walk', name: '步行', avg_speed_kmh: 5});
CREATE (tm_subway:TransportMode {mode_id: 'subway', name: '地铁', avg_speed_kmh: 50});
CREATE (tm_highspeed:TransportMode {mode_id: 'highspeed', name: '高铁', avg_speed_kmh: 300});
CREATE (tm_plane:TransportMode {mode_id: 'plane',  name: '飞机', avg_speed_kmh: 800});


// =============== STEP 2: 创建城市 ===============
CREATE (gys:City {code: 'GYS', name: '贵阳市', province: '贵州'});
CREATE (zys:City {code: 'ZYS', name: '遵义市', province: '贵州'});
CREATE (lpss:City {code: 'LPSS', name: '六盘水市', province: '贵州'});
CREATE (ass:City {code: 'ASS', name: '安顺市', province: '贵州'});
CREATE (bjs:City {code: 'BJS', name: '毕节市', province: '贵州'});
CREATE (trs:City {code: 'TRS', name: '铜仁市', province: '贵州'});
CREATE (sqx:City {code: 'SQX', name: '石阡县', province: '贵州'});
CREATE (lbx:City {code: 'LBX', name: '荔波县', province: '贵州'});
CREATE (ptx:City {code: 'PTX', name: '平塘县', province: '贵州'});
CREATE (kls:City {code: 'KLS', name: '凯里市', province: '贵州'});
CREATE (xys:City {code: 'XYS', name: '兴义市', province: '贵州'});

CREATE (szs:City {code: 'SZS', name: '深圳市', province: '广东'});

// =============== STEP 3: 创建交通枢纽 ===============
CREATE (gy_east:TransportHub {hub_id: 'gy_east_rail', name: '贵阳东站', type: 'train_station', city_code: 'GYS'});
CREATE (gy_north:TransportHub {hub_id: 'gy_north_rail', name: '贵阳北站', type: 'train_station', city_code: 'GYS'});
CREATE (gy_airport:TransportHub {hub_id: 'gy_airport', name: '贵阳龙洞堡国际机场', type: 'airport', city_code: 'GYS'});

CREATE (zy:TransportHub {hub_id: 'zy_rail', name: '遵义站', type: 'train_station', city_code: 'ZYS'});
CREATE (zy_airport:TransportHub {hub_id: 'zy_airport', name: '遵义新舟机场', type: 'airport', city_code: 'ZYS'});

CREATE (lps:TransportHub {hub_id: 'lps_rail', name: '六盘水站', type: 'train_station', city_code: 'LPSS'});
CREATE (lps_airport:TransportHub {hub_id: 'lps_airport', name: '六盘水月照机场', type: 'airport', city_code: 'LPSS'});

CREATE (as:TransportHub {hub_id: 'as_rail', name: '安顺站', type: 'train_station', city_code: 'ASS'});
CREATE (as_airport:TransportHub {hub_id: 'as_airport', name: '安顺黄果树机场', type: 'airport', city_code: 'ASS'});

CREATE (tr:TransportHub {hub_id: 'tr_rail', name: '铜仁站', type: 'train_station', city_code: 'TRS'});
CREATE (tr_airport:TransportHub {hub_id: 'tr_airport', name: '铜仁凤凰机场', type: 'airport', city_code: 'TRS'});


CREATE (sz_north:TransportHub {hub_id: 'sz_north_rail', name: '深圳北站', type: 'train_station', city_code: 'SZS'});
CREATE (sz_airport:TransportHub {hub_id: 'sz_airport', name: '深圳宝安国际机场', type: 'airport', city_code: 'SZS'});


// =============== STEP 4: 创建景点 + 票务规则 ===============
CREATE (qygz:Attraction {id: 'gys_qygz', name: '青岩古镇', city: '贵阳市', district: '青岩古镇', category: ['古镇','文化'], description: '青岩古镇'});
CREATE (qlsgy:Attraction {id: 'gys_qlsgy', name: '黔灵山公园', city: '贵阳市', district: '黔灵山公园', category: ['公园','猴子'], description: '黔灵山公园'});

CREATE (zyhy:Attraction {id: 'zys_zyhy', name: '遵义会议会址', city: '遵义市', district: '遵义会议会址', category: ['革命','文化'], description: '遵义会议会址'});
CREATE (mtz:Attraction {id: 'zys_mtz', name: '茅台镇', city: '遵义市', district: '茅台镇', category: ['文化','酒'], description: '茅台镇'});

CREATE (bch:Attraction {id: 'lpss_bch', name: '百车河', city: '六盘水市', district: '百车河', category: ['河流'], description: '百车河'});
CREATE (dlxg:Attraction {id: 'lpss_dlxg', name: '哒啦仙谷', city: '六盘水市', district: '哒啦仙谷', category: ['文化','山谷'], description: '哒啦仙谷'});

CREATE (hgspb:Attraction {id: 'ass_hgspb', name: '黄果树瀑布', city: '安顺市', district: '黄果树瀑布', category: ['公园','瀑布'], description: '黄果树瀑布'});

CREATE (fjs:Attraction {id: 'trs_fjs', name: '梵净山', city: '铜仁市', district: '梵净山', category: ['公园','寺庙'], description: '梵净山'});



//景点票务规则（结构化时间字段）
CREATE (tr_qygz:TicketRule {rule_id: 'qygz_all_09_17', start_time: '09:00', end_time: '17:00', valid_days: '1-7', price: 0.0, currency: 'CNY', ticket_type: '门票', is_peak: false});
CREATE (tr_qlsgy:TicketRule {rule_id: 'qlsgy_all_07_1730', start_time: '07:00', end_time: '17:30', valid_days: '1-7', price: 0.0, currency: 'CNY', ticket_type: '门票', is_peak: false});

CREATE (tr_zyhy:TicketRule {rule_id: 'zyhy_all_08_1730', start_time: '08:00', end_time: '17:30', valid_days: '1-7', price: 80.0, currency: 'CNY', ticket_type: '门票', is_peak: false});
CREATE (tr_mtz:TicketRule {rule_id: 'mtz_all_08_1730', start_time: '08:00', end_time: '17:30', valid_days: '1-7', price: 0.0, currency: 'CNY', ticket_type: '门票', is_peak: false});

CREATE (tr_bch:TicketRule {rule_id: 'bch_adult_08_1730', start_time: '08:00', end_time: '17:30', valid_days: '1-7', price: 40.0, currency: 'CNY', ticket_type: '门票', is_peak: false});
CREATE (tr_dlxg:TicketRule {rule_id: 'dlxg_adult_08_1730', start_time: '08:00', end_time: '17:30', valid_days: '1-7', price: 40.0, currency: 'CNY', ticket_type: '门票', is_peak: false});

CREATE (tr_hgspb:TicketRule {rule_id: 'hgspb_adult_08_1730', start_time: '08:00', end_time: '17:30', valid_days: '1-7', price: 200.0, currency: 'CNY', ticket_type: '成人票', is_peak: false});
CREATE (tr_hgspb_child:TicketRule {rule_id: 'hgspb_child_08_1730', start_time: '08:00', end_time: '17:30', valid_days: '1-7', price: 100.0, currency: 'CNY', ticket_type: '儿童票', is_peak: false});
CREATE (tr_fjs:TicketRule {rule_id: 'fjs_adult_08_1730', start_time: '08:00', end_time: '17:30', valid_days: '1-7', price: 120.0, currency: 'CNY', ticket_type: '成人票', is_peak: false});
CREATE (tr_fjs_child:TicketRule {rule_id: 'fjs_child_08_1730', start_time: '08:00', end_time: '17:30', valid_days: '1-7', price: 60.0, currency: 'CNY', ticket_type: '儿童票', is_peak: false});


// =============== STEP 5: 建立归属关系 ===============
MATCH (a:Attraction {id: 'gys_qygz'}), (c:City {code: 'GYS'}) CREATE (a)-[:LOCATED_IN]->(c);
MATCH (a:Attraction {id: 'gys_qlsgy'}), (c:City {code: 'GYS'}) CREATE (a)-[:LOCATED_IN]->(c);
MATCH (a:Attraction {id: 'zys_zyhy'}), (c:City {code: 'ZYS'}) CREATE (a)-[:LOCATED_IN]->(c);
MATCH (a:Attraction {id: 'zys_mtz'}), (c:City {code: 'ZYS'}) CREATE (a)-[:LOCATED_IN]->(c);
MATCH (a:Attraction {id: 'lpss_bch'}), (c:City {code: 'LPSS'}) CREATE (a)-[:LOCATED_IN]->(c);
MATCH (a:Attraction {id: 'lpss_dlxg'}), (c:City {code: 'LPSS'}) CREATE (a)-[:LOCATED_IN]->(c);
MATCH (a:Attraction {id: 'ass_hgspb'}), (c:City {code: 'ASS'}) CREATE (a)-[:LOCATED_IN]->(c);
MATCH (a:Attraction {id: 'trs_fjs'}), (c:City {code: 'TRS'}) CREATE (a)-[:LOCATED_IN]->(c);

MATCH (h:TransportHub {hub_id: 'gy_east_rail'}), (c:City {code: 'GYS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'gy_north_rail'}), (c:City {code: 'GYS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'gy_airport'}), (c:City {code: 'GYS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'zy_rail'}), (c:City {code: 'ZYS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'zy_airport'}), (c:City {code: 'ZYS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'lps_rail'}), (c:City {code: 'LPSS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'lps_airport'}), (c:City {code: 'LPSS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'as_rail'}), (c:City {code: 'ASS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'as_airport'}), (c:City {code: 'ASS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'tr_rail'}), (c:City {code: 'TRS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'tr_airport'}), (c:City {code: 'TRS'}) CREATE (h)-[:IN_CITY]->(c);

MATCH (h:TransportHub {hub_id: 'sz_north_rail'}), (c:City {code: 'SZS'}) CREATE (h)-[:IN_CITY]->(c);
MATCH (h:TransportHub {hub_id: 'sz_airport'}), (c:City {code: 'SZS'}) CREATE (h)-[:IN_CITY]->(c);

// =============== STEP 6: 景点 ↔ 票务规则 ===============
MATCH (a:Attraction {id: 'gys_qygz'}), (tr:TicketRule {rule_id: 'qygz_all_09_17'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 0}]->(tr);
MATCH (a:Attraction {id: 'gys_qlsgy'}), (tr:TicketRule {rule_id: 'qlsgy_all_07_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 0}]->(tr);
MATCH (a:Attraction {id: 'zys_zyhy'}), (tr:TicketRule {rule_id: 'zyhy_all_08_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 1}]->(tr); // 需提前1小时预约
MATCH (a:Attraction {id: 'zys_mtz'}), (tr:TicketRule {rule_id: 'mtz_all_08_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 0}]->(tr);
MATCH (a:Attraction {id: 'lpss_bch'}), (tr:TicketRule {rule_id: 'bch_adult_08_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 0}]->(tr);
MATCH (a:Attraction {id: 'lpss_dlxg'}), (tr:TicketRule {rule_id: 'dlxg_adult_08_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 0}]->(tr);
MATCH (a:Attraction {id: 'ass_hgspb'}), (tr:TicketRule {rule_id: 'hgspb_adult_08_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 1}]->(tr);
MATCH (a:Attraction {id: 'ass_hgspb'}), (tr:TicketRule {rule_id: 'hgspb_child_08_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 1}]->(tr);
MATCH (a:Attraction {id: 'trs_fjs'}), (tr:TicketRule {rule_id: 'fjs_adult_08_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 1}]->(tr);
MATCH (a:Attraction {id: 'trs_fjs'}), (tr:TicketRule {rule_id: 'fjs_child_08_1730'}) CREATE (a)-[:HAS_TICKET_RULE {booking_lead_hours: 1}]->(tr);


// =============== STEP 7: 景点 ↔ 交通枢纽（市内接驳） ===============
// 青岩古镇 ↔ 贵阳东站（公交、小车、地铁）
MATCH (a:Attraction {id: 'gys_qygz'}), (h:TransportHub {hub_id: 'gy_east_rail'}) CREATE (a)-[:TO_HUB {duration_min: 80, distance_km: 38.5, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 80, distance_km: 38.5, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 30, distance_km: 38.5, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 38.5, mode_ref: 'car'}]->(a), (a)-[:TO_HUB {duration_min: 50, distance_km: 38.5, mode_ref: 'subway'}]->(h),(h)-[:TO_ATT {duration_min: 50, distance_km: 38.5, mode_ref: 'subway'}]->(a);
// 青岩古镇 ↔ 贵阳北站（公交、小车、地铁）
MATCH (a:Attraction {id: 'gys_qygz'}), (h:TransportHub {hub_id: 'gy_north_rail'}) CREATE (a)-[:TO_HUB {duration_min: 60, distance_km: 25.5, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 60, distance_km: 25.5, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 20, distance_km: 25.5, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 20, distance_km: 25.5, mode_ref: 'car'}]->(a), (a)-[:TO_HUB {duration_min: 30, distance_km: 25.5, mode_ref: 'subway'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 25.5, mode_ref: 'subway'}]->(a);
// 青岩古镇 ↔ 贵阳机场（公交、小车）
MATCH (a:Attraction {id: 'gys_qygz'}), (h:TransportHub {hub_id: 'gy_airport'}) CREATE (a)-[:TO_HUB {duration_min: 120, distance_km: 80, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 120, distance_km: 80, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 60, distance_km: 80, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 60, distance_km: 80, mode_ref: 'car'}]->(a);


// 黔灵山公园 ↔ 贵阳东站（公交、小车、地铁）
MATCH (a:Attraction {id: 'gys_qlsgy'}), (h:TransportHub {hub_id: 'gy_east_rail'}) CREATE (a)-[:TO_HUB {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(a), (a)-[:TO_HUB {duration_min: 20, distance_km: 20, mode_ref: 'subway'}]->(h),(h)-[:TO_ATT {duration_min: 20, distance_km: 20, mode_ref: 'subway'}]->(a);
// 黔灵山公园 ↔ 贵阳北站（公交、小车、地铁）
MATCH (a:Attraction {id: 'gys_qlsgy'}), (h:TransportHub {hub_id: 'gy_north_rail'}) CREATE (a)-[:TO_HUB {duration_min: 20, distance_km: 10, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 20, distance_km: 10, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 10, distance_km: 10, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 10, distance_km: 10, mode_ref: 'car'}]->(a), (a)-[:TO_HUB {duration_min: 5, distance_km: 10, mode_ref: 'subway'}]->(h),(h)-[:TO_ATT {duration_min: 5, distance_km: 10, mode_ref: 'subway'}]->(a);
// 黔灵山公园 ↔ 贵阳机场（公交、小车、地铁）
MATCH (a:Attraction {id: 'gys_qlsgy'}), (h:TransportHub {hub_id: 'gy_airport'}) CREATE (a)-[:TO_HUB {duration_min: 30, distance_km: 50, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 50, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 20, distance_km: 50, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 20, distance_km: 50, mode_ref: 'car'}]->(a), (a)-[:TO_HUB {duration_min: 10, distance_km: 50, mode_ref: 'subway'}]->(h),(h)-[:TO_ATT {duration_min: 10, distance_km: 50, mode_ref: 'subway'}]->(a);


// 遵义会议会址 ↔ 遵义站（公交、小车）
MATCH (a:Attraction {id: 'zys_zyhy'}), (h:TransportHub {hub_id: 'zy_rail'}) CREATE (a)-[:TO_HUB {duration_min: 70, distance_km: 80, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 70, distance_km: 80, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 60, distance_km: 80, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 60, distance_km: 80, mode_ref: 'car'}]->(a);
// 遵义会议会址 ↔ 遵义新舟机场（公交、小车）
MATCH (a:Attraction {id: 'zys_zyhy'}), (h:TransportHub {hub_id: 'zy_airport'}) CREATE (a)-[:TO_HUB {duration_min: 80, distance_km: 120, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 80, distance_km: 120, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 70, distance_km: 120, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 70, distance_km: 120, mode_ref: 'car'}]->(a);


// 茅台镇 ↔ 遵义站（公交、小车）
MATCH (a:Attraction {id: 'zys_mtz'}), (h:TransportHub {hub_id: 'zy_rail'}) CREATE (a)-[:TO_HUB {duration_min: 180, distance_km: 200, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 180, distance_km: 200, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 120, distance_km: 200, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 120, distance_km: 200, mode_ref: 'car'}]->(a);
// 茅台镇 ↔ 遵义新舟机场（公交、小车）
MATCH (a:Attraction {id: 'zys_mtz'}), (h:TransportHub {hub_id: 'zy_airport'}) CREATE (a)-[:TO_HUB {duration_min: 180, distance_km: 210, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 180, distance_km: 210, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 120, distance_km: 210, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 120, distance_km: 210, mode_ref: 'car'}]->(a);

// 百车河 ↔ 遵六盘水站 （公交、小车）
MATCH (a:Attraction {id: 'lpss_bch'}), (h:TransportHub {hub_id: 'lps_rail'}) CREATE (a)-[:TO_HUB {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(a);
// 百车河 ↔ 六盘水月照机场 （公交、小车）
MATCH (a:Attraction {id: 'lpss_bch'}), (h:TransportHub {hub_id: 'lps_airport'}) CREATE (a)-[:TO_HUB {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(a);


// 哒啦仙谷 ↔ 遵六盘水站 （公交、小车）
MATCH (a:Attraction {id: 'lpss_dlxg'}), (h:TransportHub {hub_id: 'lps_rail'}) CREATE (a)-[:TO_HUB {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(a);
// 哒啦仙谷 ↔ 六盘水月照机场 （公交、小车）
MATCH (a:Attraction {id: 'lpss_dlxg'}), (h:TransportHub {hub_id: 'lps_airport'}) CREATE (a)-[:TO_HUB {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 20, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 15, distance_km: 20, mode_ref: 'car'}]->(a);


// 黄果树瀑布 ↔ 安顺站 （公交、小车）
MATCH (a:Attraction {id: 'ass_hgspb'}), (h:TransportHub {hub_id: 'as_rail'}) CREATE (a)-[:TO_HUB {duration_min: 120, distance_km: 150, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 120, distance_km: 150, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 80, distance_km: 150, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 80, distance_km: 150, mode_ref: 'car'}]->(a);
// 黄果树瀑布 ↔ 安顺黄果树机场 （公交、小车）
MATCH (a:Attraction {id: 'ass_hgspb'}), (h:TransportHub {hub_id: 'as_airport'}) CREATE (a)-[:TO_HUB {duration_min: 150, distance_km: 200, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 150, distance_km: 200, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 100, distance_km: 200, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 100, distance_km: 200, mode_ref: 'car'}]->(a);


// 梵净山 ↔ 铜仁站 （公交、小车）
MATCH (a:Attraction {id: 'trs_fjs'}), (h:TransportHub {hub_id: 'tr_rail'}) CREATE (a)-[:TO_HUB {duration_min: 70, distance_km: 70, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 70, distance_km: 70, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 50, distance_km: 70, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 50, distance_km: 70, mode_ref: 'car'}]->(a);
// 梵净山 ↔ 铜仁凤凰机场 （公交、小车）
MATCH (a:Attraction {id: 'trs_fjs'}), (h:TransportHub {hub_id: 'tr_airport'}) CREATE (a)-[:TO_HUB {duration_min: 30, distance_km: 50, mode_ref: 'bus'}]->(h),(h)-[:TO_ATT {duration_min: 30, distance_km: 50, mode_ref: 'bus'}]->(a), (a)-[:TO_HUB {duration_min: 25, distance_km: 50, mode_ref: 'car'}]->(h),(h)-[:TO_ATT {duration_min: 25, distance_km: 50, mode_ref: 'car'}]->(a);






// =============== STEP 8: 枢纽 ↔ 枢纽（跨城交通） ===============

// 贵阳东站 ↔ 贵阳北站 （地铁，双向）
MATCH (h1:TransportHub {hub_id: 'gy_east_rail'}), (h2:TransportHub {hub_id: 'gy_north_rail'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'subway', duration_min: 20, price: 10,
  freq_min: 5, departure_station: '贵阳东站', arrival_station: '贵阳北站'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'subway', duration_min: 20, price: 10,
  freq_min: 5, departure_station: '贵阳北站', arrival_station: '贵阳东站'
}]->(h1);
// 贵阳东站 ↔ 遵义站 （高铁，双向）
MATCH (h1:TransportHub {hub_id: 'gy_east_rail'}), (h2:TransportHub {hub_id: 'zy_rail'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 300, price: 200,
  freq_min: 120, departure_station: '贵阳东站', arrival_station: '遵义站'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 300, price: 200,
  freq_min: 120, departure_station: '遵义站', arrival_station: '贵阳东站'
}]->(h1);
// 贵阳东站 ↔ 六盘水站 （高铁，双向）
MATCH (h1:TransportHub {hub_id: 'gy_east_rail'}), (h2:TransportHub {hub_id: 'lps_rail'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 280, price: 210,
  freq_min: 100, departure_station: '贵阳东站', arrival_station: '六盘水站'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 280, price: 210,
  freq_min: 100, departure_station: '六盘水站', arrival_station: '贵阳东站'
}]->(h1);
// 贵阳东站 ↔ 安顺站 （高铁，双向）
MATCH (h1:TransportHub {hub_id: 'gy_east_rail'}), (h2:TransportHub {hub_id: 'as_rail'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 240, price: 70,
  freq_min: 20, departure_station: '贵阳东站', arrival_station: '安顺站'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 240, price: 70,
  freq_min: 20, departure_station: '安顺站', arrival_station: '贵阳东站'
}]->(h1);

// 贵阳东站 ↔ 铜仁站 （高铁，双向）
MATCH (h1:TransportHub {hub_id: 'gy_east_rail'}), (h2:TransportHub {hub_id: 'tr_rail'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 290, price: 190,
  freq_min: 50, departure_station: '贵阳东站', arrival_station: '铜仁站'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 290, price: 190,
  freq_min: 50, departure_station: '铜仁站', arrival_station: '贵阳东站'
}]->(h1);
// 贵阳东站 ↔ 深圳北站 （高铁，双向）
MATCH (h1:TransportHub {hub_id: 'gy_east_rail'}), (h2:TransportHub {hub_id: 'sz_north_rail'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 360, price: 650,
  freq_min: 180, departure_station: '贵阳东站', arrival_station: '深圳北站'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 360, price: 650,
  freq_min: 180, departure_station: '深圳北站', arrival_station: '贵阳东站'
}]->(h1);

// 贵阳北站 ↔ 深圳北站 （高铁，双向）
MATCH (h1:TransportHub {hub_id: 'gy_north_rail'}), (h2:TransportHub {hub_id: 'sz_north_rail'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 380, price: 650,
  freq_min: 180, departure_station: '贵阳北站', arrival_station: '深圳北站'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 380, price: 650,
  freq_min: 180, departure_station: '深圳北站', arrival_station: '贵阳北站'
}]->(h1);

// 铜仁站 ↔ 深圳北站 （高铁，双向）
MATCH (h1:TransportHub {hub_id: 'tr_rail'}), (h2:TransportHub {hub_id: 'sz_north_rail'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 300, price: 550,
  freq_min: 180, departure_station: '铜仁站', arrival_station: '深圳北站'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'highspeed', duration_min: 300, price: 550,
  freq_min: 180, departure_station: '深圳北站', arrival_station: '铜仁站'
}]->(h1);


// 贵阳龙洞堡国际机场 ↔ 深圳宝安国际机场 （飞机，含全流程时间）
MATCH (h1:TransportHub {hub_id: 'gy_airport'}), (h2:TransportHub {hub_id: 'sz_airport'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 120, price: 1050,
  total_time_min: 150, // 含往返机场+值机安检
  freq_per_day: 8, departure_station: '贵阳龙洞堡国际机场', arrival_station: '深圳宝安国际机场'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 120, price: 1050,
  total_time_min: 150, freq_per_day: 8, departure_station: '深圳宝安国际机场', arrival_station: '贵阳龙洞堡国际机场'
}]->(h1);

// 铜仁凤凰机场 ↔ 深圳宝安国际机场 （飞机，含全流程时间）
MATCH (h1:TransportHub {hub_id: 'tr_airport'}), (h2:TransportHub {hub_id: 'sz_airport'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 120, price: 900,
  total_time_min: 150, // 含往返机场+值机安检
  freq_per_day: 8, departure_station: '铜仁凤凰机场', arrival_station: '深圳宝安国际机场'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 120, price: 900,
  total_time_min: 150, freq_per_day: 8, departure_station: '深圳宝安国际机场', arrival_station: '铜仁凤凰机场'
}]->(h1);

// 遵义新舟机场 ↔ 贵阳龙洞堡国际机场 （飞机，含全流程时间）
MATCH (h1:TransportHub {hub_id: 'zy_airport'}), (h2:TransportHub {hub_id: 'gy_airport'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 50, price: 450,
  total_time_min: 150, // 含往返机场+值机安检
  freq_per_day: 8, departure_station: '遵义新舟机场', arrival_station: '贵阳龙洞堡国际机场'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 50, price: 450,
  total_time_min: 150, freq_per_day: 8, departure_station: '贵阳龙洞堡国际机场', arrival_station: '遵义新舟机场'
}]->(h1);
// 六盘水月照机场 ↔ 贵阳龙洞堡国际机场 （飞机，含全流程时间）
MATCH (h1:TransportHub {hub_id: 'lps_airport'}), (h2:TransportHub {hub_id: 'gy_airport'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 50, price: 450,
  total_time_min: 150, // 含往返机场+值机安检
  freq_per_day: 8, departure_station: '六盘水月照机场', arrival_station: '贵阳龙洞堡国际机场'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 50, price: 450,
  total_time_min: 150, freq_per_day: 8, departure_station: '贵阳龙洞堡国际机场', arrival_station: '六盘水月照机场'
}]->(h1);
// 安顺黄果树机场 ↔ 贵阳龙洞堡国际机场 （飞机，含全流程时间）
MATCH (h1:TransportHub {hub_id: 'as_airport'}), (h2:TransportHub {hub_id: 'gy_airport'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 50, price: 450,
  total_time_min: 150, // 含往返机场+值机安检
  freq_per_day: 8, departure_station: '安顺黄果树机场', arrival_station: '贵阳龙洞堡国际机场'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 50, price: 450,
  total_time_min: 150, freq_per_day: 8, departure_station: '贵阳龙洞堡国际机场', arrival_station: '安顺黄果树机场'
}]->(h1);
// 铜仁凤凰机场 ↔ 贵阳龙洞堡国际机场 （飞机，含全流程时间）
MATCH (h1:TransportHub {hub_id: 'tr_airport'}), (h2:TransportHub {hub_id: 'gy_airport'})
CREATE (h1)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 50, price: 450,
  total_time_min: 150, // 含往返机场+值机安检
  freq_per_day: 8, departure_station: '铜仁凤凰机场', arrival_station: '贵阳龙洞堡国际机场'
}]->(h2),
(h2)-[:INTER_CITY {
  mode_ref: 'plane', duration_min: 50, price: 450,
  total_time_min: 150, freq_per_day: 8, departure_station: '贵阳龙洞堡国际机场', arrival_station: '铜仁凤凰机场'
}]->(h1);


// =============== STEP 9: 城市内景点 ↔ 景点（市内交通） ===============
// 青岩古镇 ↔ 黔灵山公园（公交15分钟,步行30）
MATCH (a:Attraction {id: 'gys_qygz'}), (b:Attraction {id: 'gys_qlsgy'})
CREATE (a)-[:CONNECTED_BY {duration_min: 15, distance_km: 4.5, mode_ref: 'bus'}]->(b),
       (b)-[:CONNECTED_BY {duration_min: 15, distance_km: 4.5, mode_ref: 'bus'}]->(a),
       (a)-[:CONNECTED_BY {duration_min: 30, distance_km: 4.5, mode_ref: 'walk'}]->(b),
       (b)-[:CONNECTED_BY {duration_min: 30, distance_km: 4.5, mode_ref: 'walk'}]->(a);



索引++++++++++++++++++++
// 景点全文检索
CREATE FULLTEXT INDEX attraction_fulltext IF NOT EXISTS
FOR (a:Attraction) ON EACH [a.name, a.description];

// 票务规则时间范围查询加速
CREATE INDEX ticketrule_time_idx IF NOT EXISTS
FOR (tr:TicketRule) ON (tr.start_time, tr.end_time);

// 交通枢纽快速定位
CREATE INDEX hub_city_type_idx IF NOT EXISTS
FOR (h:TransportHub) ON (h.city_code, h.type);

// 跨城交通高效过滤
CREATE INDEX intercity_mode_idx IF NOT EXISTS
FOR ()-[r:INTER_CITY]-() ON (r.mode_ref, r.duration_min);

// 景点到枢纽查询优化
CREATE INDEX tohub_duration_idx IF NOT EXISTS
FOR ()-[r:TO_HUB]-() ON (r.duration_min, r.mode_ref);