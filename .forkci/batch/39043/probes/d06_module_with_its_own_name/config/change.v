module config

pub fn change() {
	mut l := &config.limits
	l.size = 3
	println(limits.size)
}
