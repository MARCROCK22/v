import tools

fn main() {
	tools.run()
	println(tools.trim(5))
	x := tools.trim(1 + 2)
	println(x)
}
