import units

type MyDegree = fn (int) int

fn twice(n int) int {
	return n * 2
}

fn main() {
	println(units.call(MyDegree(twice)))
}
