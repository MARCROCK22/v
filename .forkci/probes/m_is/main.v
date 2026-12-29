module main

import lib

struct Ban {
	n int
}

struct Kick {
	n int
}

struct Free {
	n int
}

fn main() {
	println('free ${lib.box(Free{})}')
	println('ban ${lib.box(Ban{})}')
	println('kick ${lib.box(Kick{})}')
	println('[]ban ${lib.box([Ban{}])}')
	println('[]free ${lib.box([Free{}])}')
	println('?ban ${lib.box(?Ban(Ban{}))}')
	println('?free ${lib.box(?Free(Free{}))}')
	println('&ban ${lib.box(&Ban{})}')
	println('&free ${lib.box(&Free{})}')
	println('map ${lib.box({'a': Ban{}})}')
	println('mapfree ${lib.box({'a': Free{}})}')
	println('own ${lib.box_own()}')
	println('libban ${lib.box(lib.Ban{})}')
	println('as ${lib.box_as(Ban{ n: 5 }).n} ${lib.box_as(Free{ n: 6 }).n}')
	w := lib.wrap(Ban{})
	println('cross ${lib.is_bound[Ban](w)} ${lib.is_bound[lib.Ban](w)} ${lib.is_bound[Kick](w)}')
	lw := lib.wrap(lib.Ban{})
	println('cross2 ${lib.is_bound[Ban](lw)} ${lib.is_bound[lib.Ban](lw)}')
	println('main ${w is lib.Bound[Ban]} ${w is lib.Bound[lib.Ban]}')
}
