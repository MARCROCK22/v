import tools

fn main() {
	tools.run()
	p := &tools.Pos{
		x: 3
	}
	println(tools.count(p, 2))
	q := tools.Pos{
		x: 1
	}
	println(tools.count(&q, 1))
}
