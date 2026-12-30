module main

import lib.app.zone
import user

fn main() {
	mut h := user.Held{}
	h.data[6] = 3
	println('${h.data.len} ${h.data[6]} ${sizeof(user.Held)} ${sizeof(user.Row)} ${user.size(h.data)}')
	println(zone.total())
}
