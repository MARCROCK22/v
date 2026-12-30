import mcp

struct Void {}

fn main() {
	println(mcp.new_request(1, 'tools/list', Void{}).encode())
}
