aws logs tail "resource" --follow

aws logs start-query --start-time 1652959074 --end-time 1652966331 --query-string "PZWA" \
--log-group-name "log-group-name"

