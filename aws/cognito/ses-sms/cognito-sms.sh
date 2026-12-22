1. De netwerkidentificaties (MCC & MNC)
Deze twee codes vormen samen het "adres" van het mobiele netwerk.
mcc (204): Staat voor Mobile Country Code. 204 is de unieke code voor Nederland.
mnc (8): Staat voor Mobile Network Code. In Nederland behoort 08 (of 8) toe aan KPN.
Conclusie: Dit specifieke bericht is afgeleverd aan een gebruiker op het KPN-netwerk.

2. Timing & Leveringslatentie
Deze gegevens helpen bepalen of er een vertraging optreedt binnen AWS of binnen het netwerk van de provider.
dwellTimeMs (33): Dit is de "interne AWS-latentie". AWS had 33 milliseconden nodig om het verzoek te verwerken en door te geven aan de SMS-aggregator. (Dit is erg snel).
dwellTimeMsUntilDeviceAck (2206): Dit is de "werkelijke latentie". Het duurde 2,2 seconden vanaf het moment dat AWS het bericht verstuurde totdat de telefoon van de gebruiker een signaal terugstuurde met de melding "Ik heb dit ontvangen."
Conclusie: 2,2 seconden is een acceptabele levertijd. Als dit getal 60.000 of hoger was geweest, zou de gebruiker een "vertraagde" melding hebben ontvangen.

3. Bericht- en providerinformatie
aantalBerichtonderdelen (1): Een standaard sms-bericht is 160 tekens. Als uw bericht langer is, wordt het opgesplitst in "onderdelen". Dit was een enkel, kort bericht.
smsType ("Transactioneel"): Dit bevestigt de "Prioriteit" van het bericht. Transactionele berichten (zoals OTP's) worden via paden van hogere kwaliteit gerouteerd dan "Promotionele" (marketing)berichten.
providerResponse ("Bericht is door de telefoon geaccepteerd"): Dit is de "Succes"-string van de aggregator.
Dit betekent dat de provider heeft bevestigd dat het toestel actief is en dat het bericht op het scherm is weergegeven.



aws cognito-idp admin-get-user \
    --user-pool-id "eu-west-1_e0UrIld2m" \
    --username "25958977"


aws cognito-idp admin-get-user \
    --user-pool-id "eu-west-1_e0UrIld2m" \
    --username "25958977"

# This uses a 1-day period to see if ANY data exists in the last week
START=$(date -v-7d -u +"%Y-%m-%dT%H:%M:%SZ")
END=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

aws cloudwatch get-metric-statistics \
    --namespace "AWS/Cognito" \
    --metric-name "MonthlyActiveUsers" \
    --dimensions Name=UserPoolId,Value="eu-west-1_e0UrIld2m" \
    --start-time "$START" \
    --end-time "$END" \
    --period 86400 \
    --statistics Maximum


aws sns get-sms-attributes --attributes "MonthlySpendLimit"

aws cloudwatch get-metric-statistics \
    --namespace "AWS/SNS" \
    --metric-name "SMSMonthToDateSpentUSD" \
    --start-time $(date -u -v-1d +%Y-%m-%dT%H:%M:%SZ) \
    --end-time $(date -u +%Y-%m-%dT%H:%M:%SZ) \
    --period 86400 \
    --statistics Sum


# Set Start to January 1st, 2026
START="2026-01-01T00:00:00Z"
# Set End to Now
END=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

aws cloudwatch get-metric-statistics \
    --namespace "AWS/SNS" \
    --metric-name "SMSMonthToDateSpentUSD" \
    --start-time "$START" \
    --end-time "$END" \
    --period 2592000 \
    --statistics Maximum \
    --query "sort_by(Datapoints, &Timestamp)[].{Month:Timestamp, PeakSpend:Maximum}" \
    --output table


# Look at the last 14 days, day-by-day
START=$(date -v-14d -u +"%Y-%m-%dT%H:%M:%SZ")
END=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

aws cloudwatch get-metric-statistics \
    --namespace "AWS/SNS" \
    --metric-name "SMSMonthToDateSpentUSD" \
    --start-time "$START" \
    --end-time "$END" \
    --period 86400 \
    --statistics Maximum \
    --query "sort_by(Datapoints, &Timestamp)[].{Date:Timestamp, TotalSpentThisMonth:Maximum}" \
    --output table


aws sns publish --phone-number "+31621164536" --message "Direct test from AWS" --region eu-west-1

aws cognito-idp forgot-password \
    --client-id ioj710lketfjg0mk5hmanaf6l \
    --username "25958977" \
    --debug
