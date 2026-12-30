type Jobs = chan int

fn (jobs Jobs) add(n int) {
	jobs <- n * 2
}

fn main() {
	jobs := Jobs{cap: 1}
	jobs.add(4)
	x := <-jobs
	println(x)
}
