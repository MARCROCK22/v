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

spec fn small(x u32) bool {
	return x < 100
}

fn three() int {
	return int(same(3))
}

fn same(x u32) u32
	requires small(x) {
	return x
}

pub fn unused() int {
	return three()
}
