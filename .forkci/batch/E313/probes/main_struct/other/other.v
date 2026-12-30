module other

pub struct Item {
	n int
}

pub fn show() {
	x := Item{3}
	println(x.str())
}
