const n = u8(200)
const sum = n + n

fn main() {
	queue := chan int{cap: int(sum)}
	println(queue.cap)
}
