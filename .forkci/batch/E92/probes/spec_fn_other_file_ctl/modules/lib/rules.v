module lib

spec fn small(x u32) bool {
	return x < 100
}

fn same(x u32) u32
	requires small(x) {
	return x
}
