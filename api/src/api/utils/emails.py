import smtplib
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
from email.utils import formataddr, make_msgid
from typing import Any, Optional

from jinja2 import Environment, PackageLoader, Template, select_autoescape


class EmailManager:

    subject_prefix = "[transport]"

    def __init__(
        self,
        smtp_server: Optional[str],
        smtp_port: Optional[int],
        smtp_user: Optional[str],
        smtp_password: Optional[str],
        from_email: Optional[str],
        from_display_name: Optional[str],
    ):
        self.smtp_server = smtp_server
        self.smtp_port = smtp_port
        self.smtp_user = smtp_user
        self.smtp_password = smtp_password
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
        if self.from_email is None:
            raise RuntimeError("Sender email not configured")
        message = MIMEMultipart("mixed")
        message["Subject"] = f"{self.subject_prefix} {subject}"
        message["From"] = formataddr((self.from_display_name, self.from_email))
        message["To"] = to_email
        message["Message-ID"] = make_msgid()
        message.attach(MIMEText(body))
        return message

    def send_email(self, message: MIMEMultipart) -> None:
        if (
            self.smtp_server is None
            or self.smtp_port is None
            or self.smtp_user is None
            or self.smtp_password is None
        ):
            print(
                f"No SMTP server configured, would have sent:\n{message.as_string()}"
            )
            return
        if self.from_email is None:
            raise RuntimeError("Sender email not configured")
        conn = smtplib.SMTP(self.smtp_server, self.smtp_port)
        conn.starttls()
        conn.set_debuglevel(False)
        conn.login(self.smtp_user, self.smtp_password)
        try:
            conn.sendmail(self.from_email, message["To"], message.as_string())
        finally:
            conn.close()

    def _render_template(self, template: Template, args: dict[str, Any]) -> str:
        return template.render(args)
