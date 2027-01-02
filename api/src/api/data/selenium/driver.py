import getpass
import os
from abc import abstractmethod
from concurrent.futures import Future, ThreadPoolExecutor
from typing import Any, Callable

from bs4 import BeautifulSoup
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.remote.webdriver import WebDriver

# undetected_geckodriver Firefox calls getlogin on init
# but this doesn't work in a docker container
os.getlogin = getpass.getuser

from undetected_geckodriver import Firefox  # type: ignore


def do_nothing(_: WebDriver) -> None:
    pass


class Driver:
    @abstractmethod
    def get_page_html(
        self, url: str, action: Callable[[WebDriver], None] = do_nothing
    ) -> BeautifulSoup:
        pass


class SeleniumDriver(Driver):
    def __init__(self, headless: bool = True) -> None:
        options = Options()
        options.binary_location = "/usr/lib/firefox-esr/firefox-esr"
        options.page_load_strategy = "eager"
        if headless:
            options.add_argument("--headless")

        # Collapse content processes & spare process pool
        options.set_preference("fission.autostart", False)
        options.set_preference("dom.ipc.processCount", 1)
        options.set_preference("dom.ipc.processCount.webIsolated", 1)
        options.set_preference("dom.ipc.keepProcessesAlive.web", 1)
        options.set_preference("browser.tabs.remote.warmup.enabled", False)

        # Cut software WebRender / animation CPU burn
        options.set_preference("gfx.webrender.software", True)
        options.set_preference("image.animation_mode", "none")
        options.set_preference("toolkit.cosmeticAnimations.enabled", False)

        self.driver = Firefox(options)

    def get_page_html(
        self, url: str, action: Callable[[WebDriver], None] = do_nothing
    ) -> BeautifulSoup:
        self.driver.get(url)
        action(self.driver)
        html = self.driver.page_source
        soup = BeautifulSoup(html, "html.parser")
        return soup


class DriverManager(Driver):
    def __init__(
        self,
        headless: bool,
        preloads: list[tuple[str, Callable[[WebDriver], None]]],
    ) -> None:
        self._executor = ThreadPoolExecutor(max_workers=1)
        self._driver_future: Future[SeleniumDriver] = self._executor.submit(
            self._start_driver, headless
        )
        for url, action in preloads:
            self.get_page_html(url, action)

    @staticmethod
    def _start_driver(headless: bool) -> SeleniumDriver:
        driver = SeleniumDriver(headless)
        return driver

    def __enter__(self) -> "DriverManager":
        return self

    def get_page_html(
        self, url: str, action: Callable[[WebDriver], None] = do_nothing
    ) -> BeautifulSoup:
        return self._executor.submit(self._get_page_html, url, action).result()

    def _get_page_html(
        self, url: str, action: Callable[[WebDriver], None]
    ) -> BeautifulSoup:
        return self._driver_future.result().get_page_html(url, action)

    def __exit__(
        self,
        exception_type: Any,
        exception_value: Any,
        exception_traceback: Any,
    ) -> None:
        try:
            startup_error = self._driver_future.exception()
            if startup_error is not None:
                if exception_type is None:
                    raise startup_error
            else:
                self._executor.submit(
                    lambda: self._driver_future.result().driver.quit()
                ).result()
        finally:
            self._executor.shutdown(wait=True)

    def close(self) -> None:
        self.__exit__(None, None, None)
