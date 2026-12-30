fn show[T](value T) string {
	return 'show ${value}'
}
struct It {
mut:
	n int
}
fn (mut i It) next() ?string {
	if i.n > 0 { return none }
	i.n++
	return show(i.n)
}
fn main() {
	for x in It{} { println(x) }
}
