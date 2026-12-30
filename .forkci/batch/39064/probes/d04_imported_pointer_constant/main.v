import config

fn main() {
	config.grow(mut config.state.inner)
	println(config.state.inner.n)
}
