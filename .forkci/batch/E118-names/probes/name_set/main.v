import tools

fn main() {
	tools.run()
	println(tools.set(5))
	x := tools.set(1 + 2)
	println(x)
}
