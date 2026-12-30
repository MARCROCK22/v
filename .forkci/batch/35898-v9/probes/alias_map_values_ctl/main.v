import ids

fn main() {
	_ := ids.Id(1)
	_ := ids.Vec(ids.Pair{})
	mut x := map[string]ids.Id{}
	x['a'] = 3
	println(x.values())
	for _, v in x {
		println(v)
	}
	y := x['b'] or { 7 }
	println(y)
}
