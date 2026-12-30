module main

import user
import b.conf

fn main() {
	s := user.Item{}
	println('${s.n} ${int(s.l)} ${s.x} ${s.r.len} ${conf.limit}')
}
