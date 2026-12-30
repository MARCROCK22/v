fn send(queue &chan int) {
	ch := *queue
	for i in 0 .. 3 {
		ch <- i
	}
	ch.close()
}

fn main() {
	queue := &chan int{cap: 1}
	spawn send(queue)
	ch := *queue
	mut sum := 0
	for {
		n := <-ch or { break }
		sum += n
	}
	println(sum)
}
