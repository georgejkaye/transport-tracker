from dataclasses import dataclass
from math import ceil
from typing import Callable, Optional


@dataclass
class Page[T]:
    page_size: int
    total_pages: int
    current_page: int
    items: list[T]


def get_paginated_results[T](
    get_count: Callable[[], int],
    get_results: Callable[[int, int], list[T]],
    page_size: int,
    page_no: int,
) -> Optional[Page[T]]:
    # pages are one-indexed
    if page_no <= 0:
        return None
    count = get_count()
    pages = ceil(count / page_size)
    if page_no > pages:
        return None
    rows_to_return = page_size
    first_row = page_size * (page_no - 1)
    results = get_results(rows_to_return, first_row)
    return Page(page_size, pages, page_no, results)
