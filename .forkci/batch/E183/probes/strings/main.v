fn main() {
	q := chan [2]string{cap: 1}
	q <- ['a', 'b']!
	x := <-q
	println(x)
}
