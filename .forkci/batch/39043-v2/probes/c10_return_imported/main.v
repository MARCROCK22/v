import config

fn first() &config.Limits {
	return &config.limits
}

fn main() {
	println(first().size)
}
