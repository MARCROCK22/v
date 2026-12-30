import tools

fn main() {
	tools.run()
	f := tools.count
	println(f(5))
	println([1, 2].map(tools.count(it)))
}
