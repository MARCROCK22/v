import moda
import modb

type Id = int

fn (i Id) str() string {
	return 'm(${int(i)})'
}

fn local_same[T](x T) T {
	return x
}

fn main() {
	println(local_same(moda.Id(1)))
	println(local_same(modb.Id(2)))
	println(local_same(Id(3)))
	println(moda.same(modb.Id(4)))
	println(moda.same(Id(5)))
	println(moda.same(moda.Id(6)))
}
