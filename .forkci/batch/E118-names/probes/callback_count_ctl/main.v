import tools

fn main() {
	tools.run()
	println(tools.zz_act(fn (n int) int {
		return n * 2
	}, 4))
}
