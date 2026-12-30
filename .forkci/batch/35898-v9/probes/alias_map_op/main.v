import ids { Id, Vec }

fn main() {
	_ := Id(1)
	_ := Vec(ids.Pair{})
	mut x := map[string]Vec{}
	x['a'] = Vec(ids.Pair{n: 1})
	x['b'] = Vec(ids.Pair{n: 2})
	c := x['a'] + x['b']
	println(c.n)
}
