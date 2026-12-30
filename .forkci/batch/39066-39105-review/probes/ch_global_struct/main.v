struct Owner {
	jobs chan int
}

__global owner = Owner{
	jobs: chan int{cap: 3}
}

fn main() {
	println(owner.jobs.cap)
}
