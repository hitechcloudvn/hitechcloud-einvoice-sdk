"""Example: credentials come from HITECHCLOUD_EINVOICE_KEY / HITECHCLOUD_EINVOICE_SECRET."""

from hitechcloud_einvoice import ApiError, Einvoice


def main() -> None:
    client = Einvoice()
    try:
        print(client.account.ping())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
