import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	a := []Value{len: 1, cap: 4} b := []?Value{len: 1, init: Value{}} d := [2][]Value{} e := [2][2]Value{} f := []map[string]Value{len: 1} g := [][2]Value{len: 1} h := b[0] or { Value{ n: 1 } } println('${a[0].n}${h.n}${d[1].len}${e[1][1].n}${f[0]["q"].n}${g[0][1].n}')
}
