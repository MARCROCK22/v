import units

type Degree = string

fn main() {
	units.check(Degree('a'), Degree('a'))
	println('ok')
}
