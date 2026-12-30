import units

type Degree = f64

fn main() {
	println(units.same({ 'a': Degree(1.25) }, { 'a': Degree(1.25) }))
	println(units.same({ 'a': Degree(1.25) }, { 'a': Degree(1.75) }))
}
