fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

struct It { mut: n int }
fn (mut i It) next() ?string {
	if i.n > 1 { return none }
	i.n++
	return show(i.n)
}
fn main() {
	for s in It{} { println(s) }
}
