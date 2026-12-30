import mcp

struct Empty {}

fn main() {
	println(mcp.new_request(1, 'tools/list', Empty{}).encode())
}
