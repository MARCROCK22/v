import tools

fn main() {
	tools.run()
	println(tools.count(2) or { 0 })
	println(tools.count(-1) or { 0 })
}
