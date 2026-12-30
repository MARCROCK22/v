struct Receiver {
	n int = 7
}

type Number = int | f64

fn (r Receiver) many[T Number](list ...T) int {
	return list.len
}

fn outer[T](x T) int {
	return Receiver{}.many(x)
}

fn main() {
	println(outer('a'))
}
