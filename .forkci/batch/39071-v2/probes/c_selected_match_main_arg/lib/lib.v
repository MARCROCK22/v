module lib

import value { Mode }

pub const m = Mode.off

pub fn show[T](v T) {
	println('${v} ${int(v)}')
}
