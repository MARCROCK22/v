const size = 3

fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	r := chan [size]u8{cap: 1}
	r <- [u8(1), 2, 3]!
	x := <-r
	println(x)
	println(q.len)
}
