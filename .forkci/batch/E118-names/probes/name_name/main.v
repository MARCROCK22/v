import tools

fn main() {
	tools.run()
	println(tools.name(5))
	x := tools.name(1 + 2)
	println(x)
}
