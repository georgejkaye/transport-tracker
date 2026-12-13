from dataclasses import dataclass
from math import ceil
from typing import Callable, Optional
from urllib.parse import urlencode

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
    count: int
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
    count = _get_count(get_count_result)
    pages = _get_pages(count, size, page)
    rows_to_return = size
    first_row = get_first_row(size, page)
    results = get_results(rows_to_return, first_row)
    return _build_page(results, size, page, count, pages, request)


def get_first_row(size: int, page: int) -> int:
    if page <= 0:
        raise HTTPException(404)
    if size <= 0:
        raise HTTPException(422, "Page size must be greater than zero")
    # Rows are one-indexed.
    return size * (page - 1) + 1


def create_page[T](
    items: list[T],
    count: int,
    size: int,
    page: int,
    request: Request,
) -> Page[T]:
    pages = _get_pages(count, size, page)
    return _build_page(items, size, page, count, pages, request)


def _get_pages(count: int, size: int, page: int) -> int:
    if page <= 0:
        raise HTTPException(404)
    if size <= 0:
        raise HTTPException(422, "Page size must be greater than zero")
    pages = max(1, ceil(count / size))
    if page > pages:
        raise HTTPException(404)
    return pages


def _build_page[T](
    items: list[T],
    size: int,
    page: int,
    count: int,
    pages: int,
    request: Request,
) -> Page[T]:
    return Page(
        items,
        PageMetadata(page, size, count, pages),
        PageLinks(
            _get_page_url(request, page, size),
            (_get_page_url(request, page + 1, size) if page < pages else None),
            (_get_page_url(request, page - 1, size) if page > 1 else None),
            _get_page_url(request, 1, size),
            _get_page_url(request, pages, size),
        ),
    )


def _get_page_url(request: Request, page: int, size: int) -> str:
    query = [
        (key, value)
        for key, value in request.query_params.multi_items()
        if key not in {"page", "size"}
    ]
    query.extend((("page", str(page)), ("size", str(size))))
    return f"{request.url.path}?{urlencode(query)}"


def _get_count[T](get_result: Callable[[], Optional[CountResult]]) -> int:
    result = get_result()
    if result is None:
        raise HTTPException(500, "Could not get count")
    return result.count
