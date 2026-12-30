struct Receiver {
	n int = 7
}

type Number = int | f64

fn (r Receiver) many[T Number](list ...T) int {
	return list.len
}

fn outer[T Number](list ...T) int {
	r := Receiver{}
	return r.many(...list) + r.many(list[0])
}

fn main() {
	println(outer(1, 2))
	println(outer(1.5))
}
