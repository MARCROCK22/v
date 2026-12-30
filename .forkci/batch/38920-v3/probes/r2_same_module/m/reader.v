module m

struct Local {
	size int
}

pub fn read() int {
	lib := Local{99}
	b := Box{}
	return b.n + lib.size
}
