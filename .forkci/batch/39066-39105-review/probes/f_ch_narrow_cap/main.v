const n = u8(200)

fn main() {
	q := chan int{cap: int(n + n)}
	println(q.cap)
}
