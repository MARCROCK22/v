module main

import lib
import outer

struct Ban {
	n int
}

struct Free {
	n int
}

fn main() {
	println('free ${outer.is_form(Free{})}')
	println('main ${outer.is_form(Ban{})}')
	println('outer ${outer.is_form(outer.Ban{})}')
	println('lib ${outer.is_form(lib.Ban{})}')
}
