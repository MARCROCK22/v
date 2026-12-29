import config

fn main() {
	config.limits.size = 3
	config.limits.sides << 3
	println(config.size())
	println(config.limits.sides)
}
