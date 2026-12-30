module other

pub type Item = int

pub fn (i Item) str() string {
	return 'item ${int(i)}'
}

pub type TwinItem = int

pub fn (i TwinItem) str() string {
	return 'item ${int(i)}'
}
