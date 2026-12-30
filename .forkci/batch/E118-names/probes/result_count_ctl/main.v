import tools

fn main() {
	tools.run()
	println(tools.zz_act(2) or { 0 })
	println(tools.zz_act(-1) or { 0 })
}
