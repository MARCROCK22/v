import m

enum Mode {
	off
	on
}

const limit = Mode.on

fn main() {
	println(limit)
	println(m.get())
}
