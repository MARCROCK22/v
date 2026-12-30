import ids { Id, Vec }

fn main() {
	_ := Id(1)
	_ := Vec(ids.Pair{})
	mut x := map[Id]int{}
	x[Id(3)] = 4
	println(x)
}
