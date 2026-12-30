import ids

fn main() {
	_ := ids.Id(1)
	_ := ids.Vec(ids.Pair{})
	mut x := map[ids.Id]int{}
	x[ids.Id(3)] = 4
	println(x)
}
