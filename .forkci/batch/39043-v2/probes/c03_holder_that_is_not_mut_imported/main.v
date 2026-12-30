import config

struct Holder {
mut:
	l &config.Limits
}

fn main() {
	h := Holder{
		l: &config.limits
	}
	println(h.l.size)
}
