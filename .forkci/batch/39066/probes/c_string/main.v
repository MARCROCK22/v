const queue = chan string{cap: 1}

fn main() {
	queue <- 'a'
	println(<-queue)
}
