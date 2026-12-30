struct Owner {
	jobs chan int
}

fn send(q chan int) {
	q <- 9
}

fn main() {
	o := Owner{}
	spawn send(o.jobs)
	println(<-o.jobs)
}
