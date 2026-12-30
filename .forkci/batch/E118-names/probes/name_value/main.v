import tools

fn main() {
	tools.run()
	println(tools.value(5))
	x := tools.value(1 + 2)
	println(x)
}
