module main

import lib.app.zone

const limit = 3

fn take(x [zone.limit]int) int {
	return x[6] + x.len
}

fn make() [zone.limit]int {
	return [zone.limit]int{init: index}
}

fn change(mut x [zone.limit]int) {
	x[6] = 40
}

fn main() {
	mut a := make()
	println('${take(a)} ${zone.own(a)}')
	change(mut a)
	mut b := [5]int{}
	b[4] = 10
	c := zone.far(b)
	d := zone.maybe(true) or { return }
	call := fn (x [zone.limit]int) int {
		return x[6]
	}
	println('${take(a)} ${c} ${zone.Tool{2}.method(b)} ${d} ${call(a)} ${limit}')
}
