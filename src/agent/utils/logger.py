"""控制台日志处理类。"""

import logging
import sys
from typing import Any, Optional


class ConsoleLogger:
    """控制台日志处理类，统一格式、级别，便于在项目中输出日志。"""

    def __init__(
        self,
        name: str = "agent",
        level: int = logging.INFO,
        format_string: Optional[str] = None,
        use_colors: bool = True,
    ) -> None:
        """初始化控制台日志器。

        Args:
            name: 日志器名称，用于区分不同模块。
            level: 日志级别，默认 INFO。可选 DEBUG, INFO, WARNING, ERROR。
            format_string: 自定义格式，默认带时间、级别、名称、消息。
            use_colors: 是否在终端中为级别着色（仅当 stdout 为 TTY 时生效）。
        """
        self._logger = logging.getLogger(name)
        self._logger.setLevel(level)
        # 避免重复添加 handler（例如多次实例化同名 logger）
        self._logger.handlers.clear()

        if format_string is None:
            format_string = (
                "%(asctime)s | %(levelname)-8s | %(name)s | %(message)s"
            )
        self._init_handler(level, format_string, use_colors)

        self._name = name
        self._level = level

    def _patch_handler_with_colors(
        self,
        handler: logging.StreamHandler,
        fmt: str,
        datefmt: str,
    ) -> None:
        """为控制台输出添加级别颜色（ANSI）。"""
        level_colors = {
            logging.DEBUG: "\033[36m",    # 青色
            logging.INFO: "\033[32m",     # 绿色
            logging.WARNING: "\033[33m",  # 黄色
            logging.ERROR: "\033[31m",    # 红色
        }
        reset = "\033[0m"

        class ColorFormatter(logging.Formatter):
            def format(self, record: logging.LogRecord) -> str:
                color = level_colors.get(record.levelno, reset)
                record.levelname = color + record.levelname + reset
                return super().format(record)

        handler.setFormatter(ColorFormatter(fmt, datefmt=datefmt))

    def _init_handler(
        self,
        level: int,
        format_string: str,
        use_colors: bool,
        datefmt: str = "%Y-%m-%d %H:%M:%S",
    ) -> None:
        formatter = logging.Formatter(format_string, datefmt=datefmt)
        handler = logging.StreamHandler(sys.stdout)
        handler.setLevel(level)
        handler.setFormatter(formatter)
        self._logger.addHandler(handler)
        if use_colors and sys.stdout.isatty():
            self._patch_handler_with_colors(handler, format_string, datefmt)

    def debug(self, msg: str, *args: Any, **kwargs: Any) -> None:
        """输出 DEBUG 级别日志。"""
        self._logger.debug(msg, *args, **kwargs)

    def info(self, msg: str, *args: Any, **kwargs: Any) -> None:
        """输出 INFO 级别日志。"""
        self._logger.info(msg, *args, **kwargs)

    def warning(self, msg: str, *args: Any, **kwargs: Any) -> None:
        """输出 WARNING 级别日志。"""
        self._logger.warning(msg, *args, **kwargs)

    def error(self, msg: str, *args: Any, **kwargs: Any) -> None:
        """输出 ERROR 级别日志。"""
        self._logger.error(msg, *args, **kwargs)

    def set_level(self, level: int) -> None:
        """设置日志级别。"""
        self._logger.setLevel(level)
        for h in self._logger.handlers:
            h.setLevel(level)

    @property
    def logger(self) -> logging.Logger:
        """获取底层 Logger，便于与标准 logging 兼容。"""
        return self._logger


log = ConsoleLogger().logger