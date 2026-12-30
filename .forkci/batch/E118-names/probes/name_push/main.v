import tools

fn main() {
	tools.run()
	println(tools.push(5))
	x := tools.push(1 + 2)
	println(x)
}
