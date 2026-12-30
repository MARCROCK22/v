import config

fn main() {
	unsafe {
		mut l := &config.limits
		l.size = 3
	}
	println(config.limits.size)
}
