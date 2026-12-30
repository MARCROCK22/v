struct Receiver {
	n int = 7
}

type Number = int | f64

fn (r Receiver) many[T Number](list ...T) int {
	return list.len
}

fn many[T Number](list ...T) int {
	return list.len
}

fn main() {
	r := Receiver{}
	println(r.many(1, 2) + r.many(1.5))
	println(many(1, 2) + many(1.5))
	list := [1, 2, 3]
	println(r.many(...list) + many(...list))
}
