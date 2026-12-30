import m



fn main() {
	size := 'mine'
	x := map[string]m.Box{}
	println(x['z'].s())
	y := {
		'a': m.Box{}
	}
	println(y['a'].s())
	println(size)
}
