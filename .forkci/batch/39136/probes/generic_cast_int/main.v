import ids

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	println(ids.make[Id](3))
	println(ids.make[ids.Id](3))
	println(ids.make[int](3))
}
