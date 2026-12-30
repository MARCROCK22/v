type Number = int | f64

fn many[T Number](list ...T) int {
	return list.len
}

fn main() {
	println(many(...['a', 'b']))
}
