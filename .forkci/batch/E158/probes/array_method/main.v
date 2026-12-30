import units

type Degree = []int

fn (d Degree) total() int {
	return d[0] + d[1]
}

fn main() {
	println(units.call(Degree([1, 2])))
}
