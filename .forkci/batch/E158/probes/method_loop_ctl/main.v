import units

type MyDegree = string

fn (d MyDegree) shout() string {
	return string(d) + '!'
}

fn main() {
	println(units.call([MyDegree('a'), MyDegree('b')]))
}
