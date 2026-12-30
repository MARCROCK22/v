const max = u64(0xffffffffffffffff)
const half = max >> 1

enum Level as u64 {
	a = half
}

fn test_half() {
	assert u64(Level.a) == half
	assert u64(Level.a) == u64(9223372036854775807)
}
