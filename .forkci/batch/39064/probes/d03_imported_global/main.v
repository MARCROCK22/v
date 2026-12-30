import config

fn main() {
	config.grow(mut config.active.inner)
	println(config.active.inner.n)
}
