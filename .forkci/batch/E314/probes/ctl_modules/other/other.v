module other

pub type Outer = []Inner

pub type Inner = int

pub type Row = []Cell

pub struct Cell {
pub:
	n int
}

pub fn outer() Outer {
	return Outer([Inner(1), Inner(2)])
}

pub fn row() Row {
	return Row([Cell{5}])
}
