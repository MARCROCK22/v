import tools

fn main() {
	tools.run()
	println(tools.exit(5))
	x := tools.exit(1 + 2)
	println(x)
}
