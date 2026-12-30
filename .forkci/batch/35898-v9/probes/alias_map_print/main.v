import ids { Id, Vec }

fn main() {
	_ := Id(1)
	_ := Vec(ids.Pair{})
	mut x := map[string]Id{}
	x['a'] = 3
	println(x)
	println('${x}')
	println(x['a'])
}
