module other

pub enum Item {
	green
	red
}

fn (i Item) str() string {
	return 'own'
}

pub fn show() {
	x := Item.red
	println(x.str())
	println('${x}')
}
