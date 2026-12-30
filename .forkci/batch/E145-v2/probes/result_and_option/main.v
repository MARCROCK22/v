fn find[T](items []T, wanted ?T, limit ?int) ?int {
	w := wanted or { return none }
	n := limit or { items.len }
	for i, item in items[..n] {
		if item == w {
			return i
		}
	}
	return none
}

fn check[T](item T, limit ?int) !T {
	if _ := limit {
		return error('limit')
	}
	return item
}

fn main() {
	println(find([1, 2, 3], 3, none) or { -1 })
	println(find([1, 2, 3], none, none) or { -1 })
	println(check('a', none)!)
	println(check('a', 1) or { err.msg() })
}
