import config

fn main() {
	mut n := &config.limits.size
	unsafe {
		*n = 3
	}
	println(config.limits.size)
}
