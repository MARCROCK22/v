import m

enum Mode {
	on
	off
}

fn main() {
	println(m.Box{}.n.get())
	println(int(Mode.on))
}
