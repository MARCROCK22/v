import units

type MyDegree = int

fn (d MyDegree) twice() int {
	return int(d) * 2
}

fn main() {
	println(units.call(MyDegree(4)))
}
