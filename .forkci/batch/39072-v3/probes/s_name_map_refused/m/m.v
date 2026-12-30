module m

pub type Table = map[string]int

pub fn (t Table) keys() int {
	return t.len
}
