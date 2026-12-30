import config

struct Holder {
mut:
	l &config.Limits
}

fn main() {
	mut a := config.Limits{}
	mut h := Holder{
		l: &a
	}
	h.l = &config.limits
	println(h.l.size)
}
