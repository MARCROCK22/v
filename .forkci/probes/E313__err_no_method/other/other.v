module other

pub enum Item {
	green
	red
}

pub fn show() {
	x := Item.red
	println(x.secret())
}
