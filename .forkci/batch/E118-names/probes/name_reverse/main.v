import tools

fn main() {
	tools.run()
	println(tools.reverse(5))
	x := tools.reverse(1 + 2)
	println(x)
}
