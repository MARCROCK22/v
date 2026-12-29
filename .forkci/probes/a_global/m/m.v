@[has_globals]
module m

pub __global counter = 1

pub fn get() int {
	return counter
}
