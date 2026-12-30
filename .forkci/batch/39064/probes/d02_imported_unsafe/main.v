import config

fn main() {
	unsafe { config.grow(mut config.limits.inner) }
	println(config.limits.inner.n)
}
