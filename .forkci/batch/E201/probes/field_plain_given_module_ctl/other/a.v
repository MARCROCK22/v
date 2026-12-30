module other

struct Thing {
	k int = 9
}

pub fn f() int {
	return Thing{}.k
}
