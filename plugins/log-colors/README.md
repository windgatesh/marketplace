# Log Colors

Colors the words that matter when you read logs in the terminal.

| Text | Color |
|---|---|
| `fatal`, `panic`, `critical`, `emerg` | Magenta |
| `error`, `err`, `failed`, `failure` | Red |
| `warn`, `warning` | Yellow |
| HTTP 500 to 599 | Red |
| HTTP 400 to 499 | Yellow |

HTTP codes are colored where web servers write them, after the request in quotes:

```
"GET /login HTTP/1.1" 502
```

The colors are those of your terminal theme. Only what you see changes, not the text you copy or the files.
