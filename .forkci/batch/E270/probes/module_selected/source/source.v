module source

pub const maybe = find(5)

fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

pub fn inside() string {
	if maybe == none {
		return 'none'
	} else if v := maybe {
		return 'yes ${v}'
	}
	return 'else'
}
