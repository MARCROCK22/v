import m

enum Level {
	a = m.size
}

fn test_a() {
	assert int(Level.a) == 4
}
