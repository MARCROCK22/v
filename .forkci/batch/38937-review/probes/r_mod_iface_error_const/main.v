import m

struct Mine {
	box m.Box
}

fn show(b m.Box) {
	println('${b.v.msg()} ${b.v.code()}')
}

fn main() {
	show(m.Box{})
	show(Mine{}.box)
	show(m.Box{ k: 1 })
}
