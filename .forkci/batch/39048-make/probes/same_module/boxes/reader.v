module boxes

struct Local {
	size int
}

pub fn read() int {
	sizes := Local{99}
	return Box{}.n + sizes.size
}
