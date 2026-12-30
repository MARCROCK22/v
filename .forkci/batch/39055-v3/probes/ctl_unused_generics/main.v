fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
}
struct Gate {
	n int
}
fn (g Gate) str() string {
	return 'gate'
}
struct Panel {
	n int
}
fn (p Panel) str() string {
	return same('panel')
}
fn main() {
	println(Gate{1})
}
