module main

import lib

struct Ban {}

fn main() {
	w := lib.wrap(Ban{})
	l := lib.wrap(lib.Ban{})
	println('main box: ${lib.lit(w)} ${lib.litg(w, Ban{})} ${lib.litg(w, 1)} ${lib.litm(w)} ${lib.litmg(w, Ban{})} ${lib.mg(w, Ban{})} ${lib.mg(w, lib.Ban{})}')
	println('lib  box: ${lib.lit(l)} ${lib.litg(l, Ban{})} ${lib.litg(l, 1)} ${lib.litm(l)} ${lib.litmg(l, Ban{})} ${lib.mg(l, Ban{})} ${lib.mg(l, lib.Ban{})}')
}
