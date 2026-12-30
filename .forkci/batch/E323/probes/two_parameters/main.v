fn main() {
	struct Pair[T, U] {
		first  T
		second U
	}

	a := Pair[int, string]{
		first:  1
		second: 'a'
	}
	b := Pair[bool, u8]{
		first:  true
		second: 2
	}
	println('${a.first} ${a.second}')
	println('${b.first} ${b.second}')
}
