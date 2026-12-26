import smtplib
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
from email.utils import formataddr, make_msgid
from typing import Any, Optional

from jinja2 import Environment, PackageLoader, Template, select_autoescape

from api.utils.emails.classes import SmtpConnectionDetails
from api.utils.result import Failure, Result, Success


class EmailManager:

    subject_prefix = "[transport]"

    def __init__(
        self,
        smtp: Optional[SmtpConnectionDetails],
        from_email: str,
        from_display_name: Optional[str],
    ):
        self.smtp = smtp
        self.from_email = from_email
        self.from_display_name = from_display_name

    def write_email_template(
        self, template_name: str, args: dict[str, Any]
    ) -> str:
        env = Environment(
            loader=PackageLoader("api"),
            autoescape=select_autoescape(["html", "xml"]),
        )
        template = env.get_template(template_name)
        email = self._render_template(template, args)
        return email

    def write_email(
        self, subject: str, to_email: str, body: str
    ) -> MIMEMultipart:
        message = MIMEMultipart("mixed")
        message["Subject"] = f"{self.subject_prefix} {subject}"
        message["From"] = formataddr((self.from_display_name, self.from_email))
        message["To"] = to_email
        message["Message-ID"] = make_msgid()
        message.attach(MIMEText(body))
        return message

    def send_email(self, message: MIMEMultipart) -> Result[None, str]:
        message_string = message.as_string()
        if self.smtp is None:
            print(
                f"No SMTP connection configured, would have sent:\n{message_string}"
            )
            return Failure("No SMTP connection configured")
        conn = smtplib.SMTP(self.smtp.host, self.smtp.port)
        conn.starttls()
        conn.set_debuglevel(False)
        conn.login(self.smtp.user, self.smtp.password)
        try:
            conn.sendmail(self.from_email, message["To"], message.as_string())
        except Exception as e:
            return Failure(repr(e))
        finally:
            conn.close()
        return Success(None)

    def _render_template(self, template: Template, args: dict[str, Any]) -> str:
        return template.render(args)
