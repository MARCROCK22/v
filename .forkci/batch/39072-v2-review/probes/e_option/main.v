type Ints = []?int

fn main() {
	ints := Ints([?int(1), none])
	println((ints.first() or { 5 }) + 1)
	println((ints.last() or { 5 }) + 1)
}
