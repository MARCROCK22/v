struct Box[B] {
	value B
}

type IntBox = Box[int]

fn (r IntBox) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}

fn (r Box[B]) tagged[T](x T) string {
	return 'box ${x} ${T.name}'
}

fn main() {
	u := Box[int]{}
	f := u.tagged[int]
	println(f(5))
}
