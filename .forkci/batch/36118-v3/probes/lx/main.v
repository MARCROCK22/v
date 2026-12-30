module main

import lib

struct Ban {
	n int
}

fn main() {
	w := lib.wrap(Ban{ n: 1 })
	l := lib.wrap(lib.Ban{ reason: 'r' })
	b := lib.Bound[Ban]{ proto: Ban{ n: 2 } }
	println('${b.proto.n} ${b.invoke()} ${w is lib.Bound[Ban]} ${l is lib.Bound[lib.Ban]} want 2 invoked true true')
	println('lit ${lib.lit(w)} | ${lib.lit(l)} want false - - | true r r')
	println('litg ${lib.litg(w, 1)} | ${lib.litg(l, 1)} want false - - | true r r')
	println('litg ${lib.litg(w, Ban{})} | ${lib.litg(l, Ban{})} want false - - | true r r')
	println('as ${lib.lita(l)} ${lib.litag(l, 1)} ${lib.litag(l, Ban{})} want r r r')
	println('mk ${lib.litb(1)} ${lib.litb(Ban{})} want true mk true mk')
}
