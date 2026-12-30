import config

fn main() {
	config.queue <- 1
	println(<-config.queue)
}
