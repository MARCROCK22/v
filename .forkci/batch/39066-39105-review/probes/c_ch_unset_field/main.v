struct Owner {
	jobs chan int
}

fn send(q chan int) {
	q <- 9
}

const o = Owner{}

fn main() {
	spawn send(o.jobs)
	println(<-o.jobs)
}
