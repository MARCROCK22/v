struct Deep {}

fn (d Deep) describe() string {
	return 'deep'
}

fn (d Deep) below() string {
	return 'below'
}

struct Holder[T] {
	Deep
	value T
}

fn (h Holder[T]) describe() string {
	return T.name
}

struct Outer {
	Holder[string]
}

fn main() {
	println(Outer{}.describe())
	println(Outer{}.below())
}
