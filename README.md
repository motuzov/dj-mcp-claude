```bash
docker build -t my-jupyter-dev .

mkdir -p ~/.config/jupyter-dev
openssl rand -hex 24 > ~/.config/jupyter-dev/token
chmod 600 ~/.config/jupyter-dev/token

claude            # log in with your Pro account, then exit
claude mcp add jupyter \
  -e JUPYTER_URL=http://localhost:8888 \
  -e JUPYTER_TOKEN="$JUPYTER_TOKEN" \
  -e ALLOW_IMG_OUTPUT=true \
  -- uvx jupyter-mcp-server@latest

claude mcp list 

```