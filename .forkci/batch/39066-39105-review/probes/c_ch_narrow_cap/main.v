const n = u8(200)

const q = chan int{cap: int(n + n)}

fn main() {
	println(q.cap)
}
