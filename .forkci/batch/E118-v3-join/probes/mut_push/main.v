import tools

fn main() {
	tools.run()
	mut a := [1]
	tools.push(mut a, 2)
	println(a)
}
