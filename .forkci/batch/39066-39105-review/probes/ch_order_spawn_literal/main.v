const first = take()
const queue = chan int{cap: 3}

fn take() int {
	t := spawn fn () int {
		return int(queue.cap)
	}()
	return t.wait()
}

fn main() {
	println(first)
}
