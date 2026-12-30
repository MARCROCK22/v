import tools

fn main() {
	tools.run()
	println(tools.clone(5))
	x := tools.clone(1 + 2)
	println(x)
}
