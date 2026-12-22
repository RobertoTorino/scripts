secret=$(aws secretsmanager get-secret-value --secret-id prod/lvkverkoop/vrk)

echo "$secret"

secret=$(aws secretsmanager --region eu-west-1 get-secret-value --secret-id prod/lvkverkoop/vrk --output text --query SecretString | jq -r ".vrk")

echo "$secret"

secretId=$test
aws secretsmanager get-secret-value --secret-id "$secretId" --query SecretString --output text | .\\jq.exe -r '.vrk' \n net user "${password}"


echo "$password"
echo "$test"
