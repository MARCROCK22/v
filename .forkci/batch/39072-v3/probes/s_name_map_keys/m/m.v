module m

pub type Table = map[string]int

pub fn (t Table) keys() int {
	return t.len
}

pub fn (t Table) clone() int {
	return t.len
}

pub fn make() Table {
	return Table({
		'm': 1
	})
}
