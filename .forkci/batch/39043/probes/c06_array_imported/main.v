import config

fn main() {
	mut l := &config.sides
	l << 3
	println(config.sides)
}
