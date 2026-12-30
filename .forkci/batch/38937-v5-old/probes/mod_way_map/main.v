import m



fn main() {
	x := map[string]m.Box{}
	println(x['z'].s())
	y := {'a': m.Box{}}
	println(y['a'].s())
	println(y['b'].s())
	mut z := map[string]m.Box{}
	z['q'].k = 4
	println(z['q'].s())
	w := x['z'] or { m.Box{k: 9} }
	println(w.s())
}
