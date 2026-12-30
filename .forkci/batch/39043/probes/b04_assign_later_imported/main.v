import config

fn main() {
	mut a := config.Limits{}
	mut l := &a
	l = &config.limits
	l.size = 3
	println(config.limits.size)
}
