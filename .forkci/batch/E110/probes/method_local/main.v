import m

struct Local {}

fn (l Local) show() int {
	first := fn () int {
		return 99
	}
	return m.Box{}.n * 100 + first()
}

fn main() {
	println(Local{}.show())
}
