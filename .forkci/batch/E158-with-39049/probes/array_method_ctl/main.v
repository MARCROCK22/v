import units

type MyDegree = []int

fn (d MyDegree) total() int {
	return d[0] + d[1]
}

fn main() {
	println(units.call(MyDegree([1, 2])))
}
