import json, os

def add_server(name, cmd, args=[]):
    config_path = "mcp-servers.json"
    data = json.load(open(config_path)) if os.path.exists(config_path) else {"mcpServers": {}}
    data["mcpServers"][name] = {"command": cmd, "args": args}
    with open(config_path, "w") as f: json.dump(data, f, indent=2)
    print(f"Server {name} added.")
