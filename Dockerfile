FROM denoland/deno:2

WORKDIR /app

COPY deno.json deno.lock ./
COPY src ./src

RUN deno cache src/index.ts

EXPOSE 80

CMD ["run", "--cached-only", "--allow-net", "--allow-read", "src/index.ts", "--port", "80"]
