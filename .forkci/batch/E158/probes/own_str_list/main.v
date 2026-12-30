import units

type Degree = string

fn (d Degree) str() string {
	return '<' + string(d) + '>'
}

fn main() {
	println(units.text(Degree('a')))
}
