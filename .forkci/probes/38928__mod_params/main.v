import shapes

@[params]
struct MineCfg {
	k int
	s shapes.Item
}

fn mine(c MineCfg) string {
	return "${c.k} ${c.s.shape.name()}"
}

fn main() {
	println(shapes.draw())
	println(shapes.draw(n: 2))
	println(shapes.draw(shape: shapes.Square{}))
	println(shapes.draw(shapes.Cfg{}))
	println(mine())
	println(mine(k: 3))
}
