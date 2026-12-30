module shapes

pub struct Row {
pub:
	name string
}

pub fn total(text string) int {
	mut n := 0
	for k in 0 .. 3 {
		cb := fn [text, k] () int {
			return text.len + k
		}
		n += cb()
	}
	return n
}

pub fn row_total(row Row) int {
	mut n := 0
	for _ in 0 .. 3 {
		cb := fn [row] () int {
			return row.name.len
		}
		n += cb()
	}
	return n + row.name.len
}

pub fn made(round int) int {
	text := 'r${round}'
	mut n := 0
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		n += cb()
	}
	return n + text.len
}
