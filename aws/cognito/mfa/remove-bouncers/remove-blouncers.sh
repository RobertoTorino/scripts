#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


## Remove email bounces
aws sesv2 delete-suppressed-destination \
    --email-address "matneba@hotmail.com" \
    --region eu-west-1 && echo "matneba@hotmail.com"

I get a notification of SMS failures, but I also want to include the response from the provider, which is currently not included in the notification.
In this example the provider response is "Phone is currently unreachable/unavailable".
I want to include this information in the notification so that I can better understand why the SMS failed.

{
    "notification": {
        "messageId": "405d64c7-8970-574f-b81b-06bc3d6a8b7a",
        "timestamp": "2026-05-11 10:39:22.873"
    },
    "delivery": {
        "phoneCarrier": "KPN Mobile The Netherlands B.V.",
        "mnc": 8,
        "numberOfMessageParts": 1,
        "destination": "+31645956241",
        "priceInUSD": 0.1189,
        "smsType": "Transactional",
        "mcc": 204,
        "providerResponse": "Phone is currently unreachable/unavailable",
        "dwellTimeMs": 43,
        "dwellTimeMsUntilDeviceAck": 1489
    },
    "status": "FAILURE"
}
