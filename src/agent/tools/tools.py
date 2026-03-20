# tools.py
from langchain_core.tools import tool
from agent.utils.neo4j_config import driver
import re

@tool
def attraction_info_tool(attraction_name: str, query_time: str = "10:00"):
    """
    查询景点详情与当前可入园票务信息
    参数:
      attraction_name: 景点名称（如"西湖"）
      query_time: 查询时间（格式"HH:MM"，默认"10:00"）
    """
    # 安全校验：仅允许中文/字母/数字
    if not re.match(r'^[\u4e00-\u9fa5a-zA-Z0-9\s]+$', attraction_name):
        return "景点名称包含非法字符，请使用中文或英文名称"
    if not re.match(r'^([01]?[0-9]|2[0-3]):[0-5][0-9]$', query_time):
        return "时间格式错误，请使用HH:MM格式（如10:00）"

    cypher = """
    MATCH (a:Attraction {name: $name})-[:HAS_TICKET_RULE]->(tr)
    WHERE tr.start_time <= $time AND tr.end_time >= $time
    RETURN 
        a.name AS 景点,
        a.description AS 描述,
        tr.price AS 门票价格,
        tr.ticket_type AS 票种,
        tr.start_time + ' 至 ' + tr.end_time AS 开放时段,
        tr.booking_lead_hours AS 预约要求
    LIMIT 1
    """

    try:
        with driver.session() as session:
            result = session.run(cypher, name=attraction_name, time=query_time)
            record = result.single()

            if not record:
                return f"未找到「{attraction_name}」在{query_time}的开放信息，请确认名称或查询其他时间"

            # 自然语言生成
            resp = f"**{record['景点']}**\n"
            resp += f"{record['描述']}\n"
            resp += f"今日开放：{record['开放时段']}\n"
            resp += f"门票：{record['门票价格']}元（{record['票种']}）"
            if record['预约要求'] > 0:
                resp += f"\n需提前{record['预约要求']}小时预约"
            return resp

    except Exception as e:
        return f"查询「{attraction_name}」时出错：{str(e)[:100]}"


@tool
def route_planner_tool(start_attraction: str, end_attraction: str):
    """
    规划跨城行程（含市内+跨城+市内）
    参数:
      start_attraction: 起点景点（如"深圳"）
      end_attraction: 终点景点（如"黄果树瀑布"）
    """

    cypher = """
    OPTIONAL MATCH (startA:Attraction {name: $start})
    OPTIONAL MATCH (startH:TransportHub {name: $start})
    WITH coalesce(startA, startH) AS start
    WHERE start IS NOT NULL

    OPTIONAL MATCH (endA:Attraction {name: $end})
    OPTIONAL MATCH (endH:TransportHub {name: $end})
    WITH start, coalesce(endA, endH) AS end
    WHERE end IS NOT NULL

    MATCH path = allShortestPaths((start)-[*1..5]->(end))
    // 格式化输出
    WITH path,
         [r IN relationships(path) | {
           从: startNode(r).name,
           到: endNode(r).name,
           方式: r.mode_ref,
           耗时: r.duration_min+'分钟',
           距离: r.distance_km +'千米',
           价格: r.price +'元'
         }] AS rels_detail
    RETURN 
      rels_detail AS 交通详情
    """

    try:
        with driver.session() as session:
            result = session.run(
                cypher,
                start=start_attraction,
                end=end_attraction
            )
            record = list(result)

            if not record:
                return f"「{start_attraction}」无法到达 「{end_attraction}」 "

            resp = f"*两地之间通行方式如下" + "\n"
            for i, r in enumerate(record, 1):
                resp += f"\n{i}. {r['交通详情']}\n  "
            return resp

    except Exception as e:
        print(e)
        return f"规划「{start_attraction}→{end_attraction}」路线时出错：{str(e)[:100]}"


@tool
def city_attractions_tool(city_name: str):
    """
    查询某城市景点列表（支持按类别筛选）
    参数:
      city_name: 城市名称（如"贵州、铜仁"）
    """
    cypher = """    
    MATCH (a:Attraction)-[:LOCATED_IN]->(c:City)
    WHERE c.name CONTAINS $city or c.province CONTAINS $city
    RETURN a.name AS 景点,a.city as 所在城市, a.description AS 描述, 
           [(a)-[:HAS_TICKET_RULE]->(tr) | tr.price][0] AS 门票
    ORDER BY 门票 ASC
    LIMIT 10
    """

    try:
        with driver.session() as session:
            results = session.run(cypher, city=city_name)
            records = list(results)

            if not records:
                return f"「{city_name}」暂无收录景点数据"

            resp = f"**{city_name}推荐景点**" + "\n"
            for i, r in enumerate(records, 1):
                resp += f"\n{i}. **{r['景点']}**\n   {r['所在城市']}\n   门票：{r['门票']}元"
            return resp

    except Exception as e:
        return f"查询「{city_name}」景点时出错：{str(e)[:100]}"

@tool
def city_transport_hub_tool(city_name: str):
    """
    查询某个城市的交通枢纽
    参数:
      city_name: 城市名称（如"贵州、铜仁"）
    """
    cypher = """    
        MATCH (c:City)<-[:IN_CITY]-(t:TransportHub)
        WHERE c.name CONTAINS $city or c.province CONTAINS $city
        RETURN t.name AS 交通枢纽,c.name as 所在城市
        LIMIT 10
        """

    try:
        with driver.session() as session:
            results = session.run(cypher, city=city_name)
            records = list(results)

            if not records:
                return f"「{city_name}」暂无收录交通枢纽数据"

            resp = f"{city_name}的交通枢纽" + "\n"
            for i, r in enumerate(records, 1):
                resp += f"\n{i}. **{r['交通枢纽']}**\n   {r['所在城市']}"
            return resp

    except Exception as e:
        return f"查询「{city_name}」交通枢纽时出错：{str(e)[:100]}"


if __name__ == '__main__':
    #print(city_attractions_tool.invoke("贵州"))
    # print(route_planner_tool.invoke({"start_attraction": "深圳北站", "end_attraction": "黄果树瀑布"}))
    print(city_transport_hub_tool.invoke("贵州"))