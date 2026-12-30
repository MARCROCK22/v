import ids { Id, Vec }

fn main() {
	_ := Id(1)
	_ := Vec(ids.Pair{})
	mut x := map[string]Id{}
	x['a'] = 3
	println(x.values())
	for _, v in x {
		println(v)
	}
	y := x['b'] or { 7 }
	println(y)
}
