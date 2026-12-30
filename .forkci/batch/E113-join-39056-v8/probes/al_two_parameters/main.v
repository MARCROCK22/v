struct Pair[K, V] {
	key K
	val V
}

fn (p Pair[K, V]) names[U](_ U) string {
	return '${K.name},${V.name},${U.name}'
}

fn (p Pair[K, V]) mix[U, W](u U, w W) string {
	return '${p.key}|${p.val}|${u}|${w}'
}

type Ages = Pair[string, int]

fn main() {
	a := Ages{'x', 7}
	f := a.names[bool]
	println(f(true))
	g := a.mix[f64, string]
	println(g(1.5, 'w'))
}
