fn show[T](value T) string {
	return 'show ${value}'
}

struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}

fn (h Hold) text() string {
	return h.cb()
}

fn (h &Hold) ref() string {
	return h.cb()
}

struct Outer {
	Hold
	inner Hold
}

fn main() {
	println([Hold{}][0].cb())
	println([]Hold{len: 1}[0].cb())
}
