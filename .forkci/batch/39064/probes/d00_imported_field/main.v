import config

fn main() {
	config.grow(mut config.limits.inner)
	println(config.limits.inner.n)
}
