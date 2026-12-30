import tools

fn main() {
	tools.run()
	println(tools.push(fn (n int) int {
		return n * 2
	}, 4))
}
