struct Job {
	id   int
	name string
}

fn main() {
	queue := chan Job{cap: 1}
	queue <- Job{4, 'four'}
	x := <-queue
	println(x.name)
}
