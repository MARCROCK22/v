struct Mode {
	n int = 4
}

interface Get {
	get() int
}

fn (m Mode) get() int {
	return m.n
}

struct Box {
	n Get = Mode{}
}

fn main() {
	println(Box{}.n.get())
}
