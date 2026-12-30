import units

type Label = string

fn (n Label) str() string {
	return '<' + string(n) + '>'
}

fn (n Label) size() int {
	return string(n).len * 10
}

fn (a Label) == (b Label) bool {
	return string(a).len == string(b).len
}

fn main() {
	println(units.show(Label('ab'), Label('cd')))
	println(units.show(Label('ab'), Label('c')))
}
