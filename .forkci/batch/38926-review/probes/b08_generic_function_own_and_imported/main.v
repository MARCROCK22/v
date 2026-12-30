import config

fn f[T](x T) {
	config.limits.size = 3
	config.sides << 3
	println(x)
}

fn main() {
	f(1)
	println(config.limits.size)
	println(config.sides)
}
