import units

type Name = string

fn (n Name) str() string {
	return '<' + string(n) + '>'
}

fn (n Name) size() int {
	return string(n).len * 10
}

fn (a Name) == (b Name) bool {
	return string(a).len == string(b).len
}

fn main() {
	println(units.show(Name('ab'), Name('cd')))
	println(units.show(Name('ab'), Name('c')))
}
