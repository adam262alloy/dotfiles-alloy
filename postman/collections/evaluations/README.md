# Run Alloy evaluations

The request is saved in `create-evaluation.request.yaml`. It preserves the supplied
payload and headers. Credentials are supplied at runtime.

From any directory, set these shell variables:

```sh
export ALLOY_WORKFLOW_TOKEN='<your workflow token>'
export ALLOY_BASIC_TOKEN='<the encoded token after Basic in your curl command>'
```

Run once:

```sh
postman collection run ~/.dotfiles/postman/collections/evaluations \
  --env-var "workflow_token=$ALLOY_WORKFLOW_TOKEN" \
  --env-var "basic_token=$ALLOY_BASIC_TOKEN" \
  --no-report-events
```

Run 100 sequential iterations with a one-second delay between requests:

```sh
postman collection run ~/.dotfiles/postman/collections/evaluations \
  --iteration-count 100 \
  --delay-request 1000 \
  --env-var "base-url=https://today-focaccia.api.alloy.com" \
  --env-var "workflow_token=$ALLOY_WORKFLOW_TOKEN" \
  --env-var "basic_token=$ALLOY_BASIC_TOKEN" \
  --no-report-events
```

Use `--env-var "base_url=https://another-cell.api.alloy.com"` to change the target.
The iteration count and delay are configurable; this is a sequential loop rather
than a concurrent load test. Each iteration submits the same payload.

`ALLOY_BASIC_TOKEN` is obtained from Alloy API token and API secret and is encoded per below NodeJs script:
```
 Buffer.from(`${apiToken}:${apiSecret}`, 'utf8').toString('base64')
```

 `--no-report-events` disables run-event reporting to Postman.

Basic token 

Validate the local files without sending requests:

```sh
postman collection lint ~/.dotfiles/postman/collections/evaluations
```
