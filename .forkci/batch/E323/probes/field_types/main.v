fn main() {
	struct Crate[T] {
		list  []T
		names map[string]T
		maybe ?T
		ptr   &T = unsafe { nil }
		pair  [2]T
		call  fn (T) T = unsafe { nil }
	}

	n := 5
	c := Crate[int]{
		list:  [1, 2, 3]
		names: {
			'b': 7
		}
		ptr:   &n
		pair:  [8, 9]!
	}
	println(c.list.len)
	println(c.names.keys()[0])
	println(c.names['b'])
	println(*c.ptr)
	println(c.maybe == none)
	println(c.pair[1])
}
