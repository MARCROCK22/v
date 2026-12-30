module m

pub type Items = []string

pub fn (i Items) first() string {
	return i[0]
}

pub fn (i Items) pop() string {
	return i[0]
}

pub fn (i Items) reverse() string {
	return i[0]
}

pub fn (i Items) contains(s string) string {
	return s
}

pub fn (i Items) total() string {
	return i.join('')
}
