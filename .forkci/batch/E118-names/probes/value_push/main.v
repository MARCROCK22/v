import tools

fn main() {
	tools.run()
	f := tools.push
	println(f(5))
	println([1, 2].map(tools.push(it)))
}
