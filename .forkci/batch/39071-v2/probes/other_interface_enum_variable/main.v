enum Mode {
	off
	on = 4
}

interface Get {
	get() int
}

fn (m Mode) get() int {
	return int(m)
}

struct Box {
	n Get = Mode.on
}

fn main() {
	b := Box{}
	println(b.n.get())
}
