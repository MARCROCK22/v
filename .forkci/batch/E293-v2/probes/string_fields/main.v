struct Name {
	first string
	parts []string
}

fn (n Name) greet(s string) string {
	return s + n.first + n.parts.len.str()
}

fn main() {
	n := Name{'ann' + 'a', ['x', 'y']}
	p := &n
	f := p.greet
	println(f('hi '))
	println(f('yo '))
	println(n.first)
}
