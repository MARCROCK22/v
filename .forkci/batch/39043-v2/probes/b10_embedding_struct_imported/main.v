import config

fn main() {
	mut l := &config.outer
	l.limits.size = 3
	println(config.outer.limits.size)
}
