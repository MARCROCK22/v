struct Job {
	id int
}

fn main() {
	queue := chan &Job{cap: 1}
	queue <- &Job{4}
	x := <-queue
	println(x.id)
}
