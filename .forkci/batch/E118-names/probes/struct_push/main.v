import tools

fn main() {
	tools.run()
	p := tools.Pos{
		x: 3
	}
	println(tools.push(p, 2))
	println(tools.push(tools.Pos{ x: 1 }, 1))
}
