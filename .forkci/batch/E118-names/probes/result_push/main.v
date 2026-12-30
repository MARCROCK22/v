import tools

fn main() {
	tools.run()
	println(tools.push(2) or { 0 })
	println(tools.push(-1) or { 0 })
}
