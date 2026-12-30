import m

struct Mine {
	box m.Box
}

fn show(b m.Box) {
	if kind := b.v {
		println(int(kind))
	} else {
		println('none')
	}
}

fn main() {
	show(m.Box{})
	show(Mine{}.box)
	show(m.Box{ k: 1 })
}
