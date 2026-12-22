# Info

## Environment variables for Snyk CLI
You can set environment variables to change CLI settings.

**SNYK_TOKEN** Override the token in your Snyk config settings (~/.config/configstore/snyk.json).              
**SNYK_CFG_<KEY>** Allows you to override any key that is also available as a snyk config option.              
Example, **SNYK_CFG_ORG=Distributie** overrides the default org option in config.     
Check your snyk config file:
```shell
  snyk config
```

## Snyk to HTML
You can use snyk-to-html to create an HTML report.
Install snyk-to-html:
```shell
  npm i -g snyk-to-html
```
