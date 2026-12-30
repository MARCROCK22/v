const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [2]Box[string]{init: Box[string]{'x'}}
	println('${a[0].value}${a[1].value}')
}
