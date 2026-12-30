import tools

fn main() {
	tools.run()
	println(tools.panic(5))
	x := tools.panic(1 + 2)
	println(x)
}
