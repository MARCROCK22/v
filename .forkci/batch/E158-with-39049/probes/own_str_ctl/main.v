import units

type MyDegree = string

fn (d MyDegree) str() string {
	return '<' + string(d) + '>'
}

fn main() {
	println(units.text(MyDegree('a')))
}
