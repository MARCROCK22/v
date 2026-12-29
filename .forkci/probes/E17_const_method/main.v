import config

fn main() {
	config.limits.grow()
	println(config.limits.size)
}
