module main

import lib

struct Ban {
	n int
}

enum Mode {
	a
	b
}

type Label = int

struct Crate[T] {
	z T
}

struct Free {
	n int
}

fn main() {
	println('free ${lib.is_form(Free{})}')
	println('struct ${lib.is_form(Ban{})}')
	println('enum ${lib.is_form(Mode.b)}')
	println('alias ${lib.is_form(Label(1))}')
	println('generic ${lib.is_form(Crate[int]{ z: 1 })}')
	println('array ${lib.is_form([Ban{}])}')
	println('option ${lib.is_form(?Ban(Ban{}))}')
	println('pointer ${lib.is_form(&Ban{})}')
	table := {
		'a': Ban{}
	}
	println('map ${lib.is_form(table)}')
	println('own ${lib.is_form(lib.Ban{})}')
}
