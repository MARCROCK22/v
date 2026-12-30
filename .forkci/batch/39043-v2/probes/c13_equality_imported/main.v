import config

fn main() {
	a := unsafe { &config.limits }
	println(a == &config.limits)
}
