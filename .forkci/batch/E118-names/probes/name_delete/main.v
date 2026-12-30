import tools

fn main() {
	tools.run()
	println(tools.delete(5))
	x := tools.delete(1 + 2)
	println(x)
}
