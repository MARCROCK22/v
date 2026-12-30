import config

fn main() {
	mut l := unsafe { &config.limits }
	l.size = 3
	println(config.limits.size)
}
