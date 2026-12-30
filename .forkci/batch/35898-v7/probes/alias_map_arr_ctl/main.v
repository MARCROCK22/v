import ids

fn main() {
	_ := ids.Id(1)
	_ := ids.Vec(ids.Pair{})
	mut x := map[string][]ids.Id{}
	x['a'] << ids.Id(3)
	println(x)
	println(x['a'])
}
