import m

@[params]
struct Mine {
	q int
	box m.Box
}

fn mine(c Mine) string {
	return "${c.q} ${c.box.s()}"
}

fn main() {
	println(m.draw())
	println(m.draw(k: 1))
	println(m.draw(m.Cfg{}))
	println(mine())
	println(mine(q: 1))
}
