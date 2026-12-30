module main

import lib
import other

struct Zan {
mut:
	name string
}

fn main() {
	mut all := [lib.Named(Zan{ name: 'main' }), lib.Named(lib.Ban{ name: 'lib' }), lib.Named(other.Ban{ name: 'other' })]
	for mut n in all {
		old := lib.get(n)
		lib.set(mut n, old + '2')
		println('${old} ${lib.get(n)} ${n.name}')
	}
}
