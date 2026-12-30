type Jobs = chan Job

struct Job {
	id   int
	name string
}

fn main() {
	queue := Jobs{cap: 1}
	queue <- Job{4, 'four'}
	x := <-queue
	println(x.name)
}
