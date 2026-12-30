fn show[T](value T) string {
	return 'show ${value}'
}
struct Node {
	next []Node = []Node{len: 0}
	cb   fn () string = fn () string { return show(4) }
}
fn main() {
	_ := show(u8(9))
	println(Node{}.cb())
}
