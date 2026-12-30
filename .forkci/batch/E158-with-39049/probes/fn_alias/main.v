import units

type Degree = fn (int) int

fn twice(n int) int {
	return n * 2
}

fn main() {
	println(units.call(Degree(twice)))
}
