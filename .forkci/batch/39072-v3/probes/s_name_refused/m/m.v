module m

pub type Items = []string

pub fn (i Items) last() string {
	return i[0]
}
