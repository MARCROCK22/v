module shapes

pub type Value = int | string
pub type Id = int
pub type Names = []string

pub enum Color {
	red
	green
}

pub struct Item {
pub mut:
	n int = 3
}

pub fn kind(v Value) string {
	return match v {
		int { 'int' }
		string { 'string' }
	}
}
