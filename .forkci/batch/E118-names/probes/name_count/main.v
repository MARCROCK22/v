import tools

fn main() {
	tools.run()
	println(tools.count(5))
	x := tools.count(1 + 2)
	println(x)
}
