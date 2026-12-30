module lib

pub fn used() int {
	return keys()
}

fn keys() int {
	mut m := map[string]fn () int{}
	m['a] b'] = fn () int {
		return 4
	}
	return m.len
}

// three returns the number of the spec
fn three() int {
	return 3
}

pub fn unused() int {
	return three()
}
