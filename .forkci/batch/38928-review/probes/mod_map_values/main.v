import shapes


fn main() {
	m := map[string]shapes.Item{}
	println(m['x'].shape.name())
	k := {'a': shapes.Item{}}
	println(k['a'].shape.name())
	println(k['b'].shape.name())
}
