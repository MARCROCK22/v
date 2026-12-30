import kinds

fn main() {
	c := kinds.Color.blue
	f := c.tag[int]
	println(f(5))
	v := kinds.Any(1)
	g := v.label[string]
	println(g('x'))
	n := kinds.Named(kinds.User{'u'})
	h := n.greet[int]
	println(h(5))
	println(kinds.inside())
}
