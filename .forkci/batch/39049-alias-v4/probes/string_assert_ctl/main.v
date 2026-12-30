import units

type MyDegree = string

fn main() {
	units.check(MyDegree('a'), MyDegree('a'))
	println('ok')
}
