import units

type Degree = string

fn (d Degree) shout() string {
	return string(d) + '!'
}

fn main() {
	println(units.call([Degree('a'), Degree('b')]))
}
