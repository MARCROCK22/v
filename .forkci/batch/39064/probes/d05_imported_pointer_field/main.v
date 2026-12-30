import config

fn main() {
	config.grow(mut config.limits.ref)
	println(config.limits.ref.n)
}
