module m

pub type Items = []string

pub fn (i Items) total() string {
	return i.join('')
}
