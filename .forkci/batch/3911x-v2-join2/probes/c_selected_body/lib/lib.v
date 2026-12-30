module lib

import value { Mode }

pub const c = int(Mode.on)

pub fn f() {
	println(int(Mode.on))
	println(Mode.on)
}
