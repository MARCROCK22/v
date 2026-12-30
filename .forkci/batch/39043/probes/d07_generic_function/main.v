import config

fn change[T](x T) {
	mut l := &config.limits
	l.size = 3
	println(x)
}

fn main() {
	change(1)
	println(config.limits.size)
}
