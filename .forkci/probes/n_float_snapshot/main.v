module main

import amounts

const derived = f64(0.3)

fn first(v f64, tag int) f64 {
	return v
}

fn args(flag bool) {
	x := f32(0.1)
	saved := first(x + amounts.derived, if flag { 0 } else { 1 })
	alias := first(x + amounts.copied, if flag { 0 } else { 1 })
	println(saved == f32(0.2))
	println(alias == saved)
	println(derived)
}

fn main() {
	args(true)
}
