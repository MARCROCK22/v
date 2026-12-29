fn show[T](value T) string {
	return "show ${value}"
}

struct C {}
fn (c C) run() string { return show(1) }
@[export: 'go_it']
fn go_it() int { $for m in C.methods { println(C{}.$m()) } return 1 }
fn main() { println(go_it()) }
