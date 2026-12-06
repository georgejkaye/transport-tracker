from dataclasses import dataclass
from math import ceil
from typing import Callable, Optional

from fastapi import HTTPException, Request

from api.db.types.count import CountResult


@dataclass
class PageLinks:
    self: str
    next: Optional[str]
    prev: Optional[str]
    first: str
    last: str


@dataclass
class PageMetadata:
    page: int
    size: int
    total_pages: int


@dataclass
class Page[T]:
    items: list[T]
    meta: PageMetadata
    links: PageLinks


def get_paginated_results[T](
    get_count_result: Callable[[], Optional[CountResult]],
    get_results: Callable[[int, int], list[T]],
    size: int,
    page: int,
    request: Request,
) -> Page[T]:
    # pages are one-indexed
    if page <= 0:
        raise HTTPException(404)
    count = _get_count(get_count_result)
    pages = ceil(count / size)
    if page > pages:
        raise HTTPException(404)
    rows_to_return = size
    # rows are one-indexed
    first_row = (size * (page - 1)) + 1
    results = get_results(rows_to_return, first_row)
    return Page(
        results,
        PageMetadata(page, size, pages),
        PageLinks(
            _get_page_url(request, page, size),
            (_get_page_url(request, page + 1, size) if page <= pages else None),
            (_get_page_url(request, page - 1, size) if page > 1 else None),
            _get_page_url(request, 1, size),
            _get_page_url(request, count, size),
        ),
    )


def _get_page_url(request: Request, page: int, size: int) -> str:
    return f"{request.url.path}?page={page}&size={size}"


def _get_count[T](get_result: Callable[[], Optional[CountResult]]) -> int:
    result = get_result()
    if result is None:
        raise HTTPException(500, "Could not get count")
    return result.count
