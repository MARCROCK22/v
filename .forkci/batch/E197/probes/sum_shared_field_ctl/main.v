struct A {
	id int
}

struct B {
	id int
}

type AB = A | B

fn (v AB) tag[T](x T) string {
	return '${v.id}:${x}'
}

fn main() {
	v := AB(B{7})
	println(v.id)
	f := v.tag[int]
	println(f(v.id))
}
