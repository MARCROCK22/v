import tools

fn main() {
	tools.run()
	println(tools.sort(5))
	x := tools.sort(1 + 2)
	println(x)
}
