import tools

fn main() {
	tools.run()
	p := tools.Pos{
		x: 3
	}
	println(tools.count(p, 2))
	println(tools.count(tools.Pos{ x: 1 }, 1))
}
