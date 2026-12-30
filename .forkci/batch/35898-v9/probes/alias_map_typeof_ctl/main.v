import ids

fn main() {
	_ := ids.Id(1)
	_ := ids.Vec(ids.Pair{})
	mut x := map[string]ids.Id{}
	x['a'] = 3
	println(typeof(x).name)
	println(typeof(x['a']).name)
}
