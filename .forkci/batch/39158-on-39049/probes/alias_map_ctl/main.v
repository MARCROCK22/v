import units

type MyDegree = f64

fn main() {
	println(units.same({ 'a': MyDegree(1.25) }, { 'a': MyDegree(1.25) }))
	println(units.same({ 'a': MyDegree(1.25) }, { 'a': MyDegree(1.75) }))
}
