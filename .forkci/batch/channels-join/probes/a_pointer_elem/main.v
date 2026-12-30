type Jobs = chan &Job

struct Job {
	id int
}

fn main() {
	queue := Jobs{cap: 1}
	queue <- &Job{4}
	x := <-queue
	println(x.id)
}
