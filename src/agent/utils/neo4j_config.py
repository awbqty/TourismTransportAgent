#from langchain_neo4j import Neo4jGraph
from langchain_neo4j import Neo4jGraph
from neo4j import GraphDatabase

from agent.utils.env_utils import NEO4J_URI, NEO4J_USERNAME, NEO4J_PASSWORD, NEO4J_DATABASE

# 创建Neo4jGraph实例（用于简单查询）
# refresh_schema=False：无 APOC 插件时也能连接；安装 APOC 后可改为 True 或之后调用 refresh_schema()
graph = Neo4jGraph(
    url=NEO4J_URI,
    username=NEO4J_USERNAME,
    password=NEO4J_PASSWORD,
    database=NEO4J_DATABASE,
    refresh_schema=False,
)

# 原生驱动（用于复杂查询）
driver = GraphDatabase.driver(
    NEO4J_URI,
    auth=(NEO4J_USERNAME, NEO4J_PASSWORD),
    database=NEO4J_DATABASE
)


if __name__ == '__main__':
    try:
        graph.refresh_schema()
        print("图数据库Schema:", graph.schema)
    except Exception as e:
        if "apoc.meta.data" in str(e) or "APOC" in str(e):
            print("当前 Neo4j 未安装/启用 APOC，无法自动拉取 schema。")
            print("连接正常，graph/driver 可用于查询。如需 schema 功能，请在 Neo4j 中安装 APOC 插件。")
        else:
            raise