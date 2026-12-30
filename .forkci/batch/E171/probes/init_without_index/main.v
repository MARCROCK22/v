const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [size]Box[string]{init: Box[string]{'x'}}
	println('${a[0].value}${a[1].value}')
}
