import lib

fn id[T](x T) T {
	return x
}

fn main() {
	println(lib.make(1).n)
	println(lib.run())
	println(id(lib.make(3)).n)
}
