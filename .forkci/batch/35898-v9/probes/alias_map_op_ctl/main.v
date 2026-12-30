import ids

fn main() {
	_ := ids.Id(1)
	_ := ids.Vec(ids.Pair{})
	mut x := map[string]ids.Vec{}
	x['a'] = ids.Vec(ids.Pair{n: 1})
	x['b'] = ids.Vec(ids.Pair{n: 2})
	c := x['a'] + x['b']
	println(c.n)
}
