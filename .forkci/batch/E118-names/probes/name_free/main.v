import tools

fn main() {
	tools.run()
	println(tools.free(5))
	x := tools.free(1 + 2)
	println(x)
}
