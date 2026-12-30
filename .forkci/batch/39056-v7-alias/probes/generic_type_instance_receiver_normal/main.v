struct Box[B] {
	value B
}

type IntBox = Box[int]

fn (r Box[int]) tagged[T](x T) string {
	return 'instance ${x} ${T.name}'
}

fn main() {
	u := Box[int]{}
	f := u.tagged[int]
	println(f(5))
}
