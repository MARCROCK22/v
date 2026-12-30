import tools

fn main() {
	tools.run()
	f := tools.zz_act
	println(f(5))
	println([1, 2].map(tools.zz_act(it)))
}
