fn main() {
	q := chan [4]u8{cap: 1}
	q <- [u8(1), 2, 3, 4]!
	x := <-q
	println(x[3])
}
