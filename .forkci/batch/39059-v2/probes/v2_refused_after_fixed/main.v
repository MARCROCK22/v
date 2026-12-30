struct Receiver {
	n int = 7
}

type Number = int | f64

fn (r Receiver) many[T Number](sep string, list ...T) int {
	return list.len + sep.len
}

fn main() {
	r := Receiver{}
	println(r.many('-', 'a'))
}
