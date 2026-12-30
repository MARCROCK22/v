module main

import config

struct Holder {
mut:
	limits &config.Limits
}

fn main() {
	mut l := &config.limits
	l.size = 3
	l = &config.limits
	r := &config.limits
	mut refs := []&config.Limits{}
	refs << &config.limits
	mut holder := Holder{
		limits: &config.limits
	}
	println(r.size + refs.len + holder.limits.size)
}
