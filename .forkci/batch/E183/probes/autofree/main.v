fn main() {
	q := chan [2]string{cap: 1}
	q <- ['a'.repeat(3), 'b'.repeat(3)]!
	x := <-q
	println(x)
}
