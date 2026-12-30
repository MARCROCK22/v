const q = chan chan int{cap: 1}

fn main() {
	q <- chan int{cap: 4}
	x := <-q
	println(x.cap)
}
