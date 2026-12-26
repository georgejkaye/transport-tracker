from dataclasses import dataclass


@dataclass
class SmtpConnectionDetails:
    host: str
    port: int
    user: str
    password: str
