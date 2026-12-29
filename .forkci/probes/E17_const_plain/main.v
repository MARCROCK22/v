import config

fn main() {
	config.sides << 3
	config.sides[0] = 9
	println(config.sides)
}
