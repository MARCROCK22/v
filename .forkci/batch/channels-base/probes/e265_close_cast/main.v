type Jobs = chan int

fn main() {
	jobs := Jobs(chan int{cap: 2})
	jobs <- 1
	jobs.close()
	first := <-jobs or { -1 }
	second := <-jobs or { -1 }
	println(first)
	println(second)
}
