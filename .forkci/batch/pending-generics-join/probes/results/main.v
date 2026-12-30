enum Color {
	red
	blue
}

fn (c Color) maybe[T](x T) ?T {
	return if c == .blue { x } else { none }
}

fn (c Color) many[T](x T) [2]T {
	return [x, x]!
}

fn (c Color) none_at_all[T](x T) {
	println('${c} ${x}')
}

fn main() {
	c := Color.blue
	f := c.maybe[int]
	println(f(5) or { 0 })
	r := Color.red
	g := r.maybe[int]
	println(g(5) or { 0 })
	h := c.many[int]
	println(h(5))
	k := c.none_at_all[string]
	k('x')
}
