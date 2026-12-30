import units

type MyDegree = u8

fn main() {
	println(units.ops(MyDegree(1), MyDegree(2)))
}
