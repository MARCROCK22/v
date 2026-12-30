@[has_globals]
module store

pub __global lists = [[1, 2]]

pub fn fill(mut s []int) {
	s[0] = 9
}
