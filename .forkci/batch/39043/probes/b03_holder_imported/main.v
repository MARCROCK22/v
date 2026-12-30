import config

struct Holder {
mut:
	l &config.Limits
}

fn main() {
	mut h := Holder{
		l: &config.limits
	}
	h.l.size = 3
	println(config.limits.size)
}
