import tools

fn main() {
	tools.run()
	println(tools.last(5))
	x := tools.last(1 + 2)
	println(x)
}
