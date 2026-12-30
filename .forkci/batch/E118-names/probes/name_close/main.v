import tools

fn main() {
	tools.run()
	println(tools.close(5))
	x := tools.close(1 + 2)
	println(x)
}
