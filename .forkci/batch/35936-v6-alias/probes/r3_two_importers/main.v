module main

import x.app.zone as xz
import y.app.zone as yz

fn same[T](value T) T {
	return value
}

fn main() {
	a := same(xz.Own{})
	b := same(yz.Own{})
	f := fn [a, b] () int {
		return a.near.len * 10 + b.near.len
	}
	println('${xz.sizes()} ${yz.sizes()} ${f()} ${b.far.len}')
}
