import tools

fn main() {
	tools.run()
	p := tools.Pos{
		x: 3
	}
	println(tools.zz_act(p, 2))
	println(tools.zz_act(tools.Pos{ x: 1 }, 1))
}
