import units

type Degree = int

fn (d Degree) twice() int {
	return int(d) * 2
}

fn main() {
	println(units.call(Degree(4)))
}
