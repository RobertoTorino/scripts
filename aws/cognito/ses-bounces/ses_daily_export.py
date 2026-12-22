import boto3
import json
import csv
import time

QUEUE_URL = "https://sqs.eu-west-1.amazonaws.com/769369456184/PROD-SesEmailSendingEventQueue"
REGION = "eu-west-1"
OUTFILE = "ses-delivery-export-ALL.csv"

sqs = boto3.client("sqs", region_name=REGION)

print("Starting FULL SES Delivery export")
print("Output file:", OUTFILE)
print("WARNING: This script will DRAIN the SQS queue.")
print()

processed_messages = 0
written_rows = 0

with open(OUTFILE, "w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f)
    writer.writerow([
        "send_time",
        "delivery_time",
        "recipient",
        "delay_ms",
        "remote_mta_ip",
        "smtp_response"
    ])

    while True:
        # Always trust queue attributes, never empty polls
        attrs = sqs.get_queue_attributes(
            QueueUrl=QUEUE_URL,
            AttributeNames=["ApproximateNumberOfMessages"]
        )
        remaining = int(attrs["Attributes"]["ApproximateNumberOfMessages"])

        if remaining == 0:
            print("Queue empty. Export finished.")
            break

        response = sqs.receive_message(
            QueueUrl=QUEUE_URL,
            MaxNumberOfMessages=10,
            WaitTimeSeconds=2,
            VisibilityTimeout=30
        )

        messages = response.get("Messages", [])
        if not messages:
            time.sleep(1)
            continue

        for msg in messages:
            processed_messages += 1

            try:
                # SNS envelope
                body = json.loads(msg["Body"])
                ses_event = json.loads(body["Message"])

                if ses_event.get("eventType") == "Delivery":
                    mail = ses_event.get("mail", {})
                    delivery = ses_event.get("delivery", {})

                    send_time = mail.get("timestamp")
                    recipients = mail.get("destination", [])

                    for recipient in recipients:
                        writer.writerow([
                            send_time,
                            delivery.get("timestamp"),
                            recipient,
                            delivery.get("processingTimeMillis"),
                            delivery.get("remoteMtaIp"),
                            delivery.get("smtpResponse")
                        ])
                        written_rows += 1

            except Exception as e:
                print(f"Failed to parse message: {e}")

            # Delete message after processing
            sqs.delete_message(
                QueueUrl=QUEUE_URL,
                ReceiptHandle=msg["ReceiptHandle"]
            )

            if processed_messages % 500 == 0:
                print(
                    f"Processed {processed_messages} messages | "
                    f"Wrote {written_rows} rows | "
                    f"~{remaining} remaining"
                )

print()
print("DONE")
print(f"Messages processed: {processed_messages}")
print(f"CSV rows written:   {written_rows}")
print(f"File created:       {OUTFILE}")
