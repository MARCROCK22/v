module main

import user

struct Local {
	limit int
}

fn main() {
	conf := Local{8}
	s := user.Item{}
	println('${s.n} ${conf.limit}')
}
