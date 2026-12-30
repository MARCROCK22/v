module m

pub type Items = []string

pub fn (i Items) last() string {
	return i[0]
}

pub fn (i Items) clone() string {
	return i[0]
}

pub fn (i Items) filter() string {
	return i[0]
}

pub fn make() Items {
	return Items(['m'])
}
