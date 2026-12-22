Finding the canonical user ID for your AWS account
This is a 'default' form of the AWS account ID represented as an alpha-numeric identifier,
like 0lybn1c57d6nnfybau0yk2jwb4h2soj0g2t22zp9n51ci0mvarhh2bv7yfyiqdk5.
For example, you can use this identifier to identify an AWS account when granting cross-account access to buckets and objects using Amazon S3.
You can specify AWS account identifiers in the Principal element of a resource-based policy or in condition keys that support principals.
This delegates authority to that account, giving permissions to that account to perform certain actions.

There are actually three ways to specify an account principal in a resource based policy.
"Principal": { "AWS": "arn:aws:iam::100000100001:root" }
"Principal": { "AWS": "200002000002" }
"Principal": { "CanonicalUser": "0lybn1c57d6nnfybau0yk2jwb4h2soj0g2t22zp9n51ci0mvarhh2bv7yfyiqdk5" }

Both ARN and the shortened account ID behave the same way.
Either way it does not limit permissions to only the root user of the account.
Not all AWS services support the canonical version of an account principal.
But you can use it for instace in an s3 policy.
You can also combine all three versions in one statement, example:

"Principal": {
  "AWS": [
    "arn:aws:iam::100000100001:root",
    "200002000002"
  ],
  "CanonicalUser": "0lybn1c57d6nnfybau0yk2jwb4h2soj0g2t22zp9n51ci0mvarhh2bv7yfyiqdk5"
}




