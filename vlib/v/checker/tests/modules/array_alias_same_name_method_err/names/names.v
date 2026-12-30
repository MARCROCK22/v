module names

pub type Items = []string

pub fn (items Items) last() string {
	return items[0]
}

pub fn make() Items {
	return Items(['a'])
}
