from dataclasses import dataclass


@dataclass
class Success[T]:
    result: T


@dataclass
class Failure[U]:
    error: U


type Result[T, U] = Success[T] | Failure[U]
