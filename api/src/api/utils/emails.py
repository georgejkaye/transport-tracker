import smtplib
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
from email.utils import formataddr, make_msgid
from typing import Any

from jinja2 import Environment, PackageLoader, Template, select_autoescape

from api.utils.environment import (
    get_env_variable,
    get_mandatory_env_variable,
    get_mandatory_secret,
)

from_email = get_mandatory_env_variable("FROM_EMAIL")
from_display_name = get_mandatory_env_variable(
    "FROM_DISPLAY_NAME", "Transport Tracker"
)
smtp_server = get_env_variable("SMTP_SERVER")
smtp_port = int(get_mandatory_env_variable("SMTP_PORT"))
smtp_user = get_mandatory_env_variable("SMTP_USER")
smtp_password = get_mandatory_secret("SMTP_PASSWORD_FILE")

subject_prefix = "[transport]"


def render_template(template: Template, args: dict[str, Any]) -> str:
    return template.render(args)  # type: ignore


def write_email_template(template_name: str, args: dict[str, Any]) -> str:
    env = Environment(
        loader=PackageLoader("api"),
        autoescape=select_autoescape(["html", "xml"]),
    )
    template = env.get_template(template_name)
    email = render_template(template, args)
    return email


def write_email(subject: str, to_email: str, body: str) -> MIMEMultipart:
    message = MIMEMultipart("mixed")
    message["Subject"] = f"{subject_prefix} {subject}"
    message["From"] = formataddr((from_display_name, from_email))
    message["To"] = to_email
    message["Message-ID"] = make_msgid()
    message.attach(MIMEText(body))
    return message


def send_email(message: MIMEMultipart):
    if smtp_server is None:
        print(
            f"No SMTP server configured, would have sent:\n{message.as_string()}"
        )
        return
    conn = smtplib.SMTP(smtp_server, smtp_port)
    conn.starttls()
    conn.set_debuglevel(False)
    conn.login(smtp_user, smtp_password)
    try:
        conn.sendmail(from_email, message["To"], message.as_string())
    finally:
        conn.close()
