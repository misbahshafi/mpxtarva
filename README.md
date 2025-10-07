## Product Agent Backend

TypeScript Express backend that exposes a Keepa-like product search API backed by an agent that parses natural language prompts into structured search parameters.

### Quickstart

1. Install dependencies:

```bash
npm install
```

2. Configure environment:

Create a `.env` file based on `.env.example` and fill in your keys.

3. Run in dev:

```bash
npm run dev
```

Server runs on `http://localhost:3000`.

### Endpoints

- POST `/api/search-products`
  - body:
    ```json
    {
      "prompt": "search string from user",
      "options": {
        "marketplace": "US",
        "page": 1,
        "pageSize": 20,
        "filters": { }
      }
    }
    ```

### Agent integration

Replace `src/services/agent.ts` implementation with your agent. It should expose an async function `agentParseSearchIntent(prompt, options)` that returns `{ keywords, marketplace, page, pageSize, filters }`.

### Keepa integration

Replace the placeholder in `src/services/keepaClient.ts` with real endpoint and parameter mapping once you provide the exact API shape. Set `KEEPA_API_KEY` in `.env`.



