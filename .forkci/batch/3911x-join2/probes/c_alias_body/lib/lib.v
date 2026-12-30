module lib

import value

pub type Mode = value.Mode

pub fn f() {
	println(int(Mode.on))
	println(Mode.on)
}
