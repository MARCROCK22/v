import tools

fn main() {
	tools.run()
	println(tools.count(fn (n int) int {
		return n * 2
	}, 4))
}
