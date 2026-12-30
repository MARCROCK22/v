const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [Box[int]{1}, Box[int]{2}]!
	mut m := map[string][2]Box[int]{}
	m['a'] = a
	println(m['a'][1].value)
	mut list := [][2]Box[int]{}
	list << a
	println(list[0][1].value)
	b := [2]Box[int]{}
	println(b[..].map(it.value))
}
