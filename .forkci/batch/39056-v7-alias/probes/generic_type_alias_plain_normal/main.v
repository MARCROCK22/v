struct Box[B] {
	value B
}

type IntBox = Box[int]

fn (r Box[B]) tagged[T](x T) string {
	return 'box ${x} ${T.name}'
}

fn (r IntBox) tagged(x int) string {
	return 'alias ${x}'
}

fn main() {
	u := IntBox(Box[int]{})
	f := u.tagged[int]
	println(f(5))
}
