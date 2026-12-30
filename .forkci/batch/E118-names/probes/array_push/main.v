import tools

fn main() {
	tools.run()
	a := [1]
	println(tools.push(a, 2))
	println(tools.push([3], 4))
}
