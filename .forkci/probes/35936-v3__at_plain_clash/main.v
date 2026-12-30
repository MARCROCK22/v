module main

import user
import b.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn main() {
	b := Buffer{}
	h := user.Held{}
	println('${b.data.len} ${sizeof(Buffer)} ${h.data.len} ${sizeof(user.Held)} ${user.size(h.data)}')
}
