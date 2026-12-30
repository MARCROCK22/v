module other

pub type Item = int | string

pub fn (i Item) kind() string {
	return if i is int { 'int' } else { 'string' }
}

pub enum Color {
	red
	blue
}

pub fn show() {
	println(Item(3).kind())
	println((Item('a')).kind())
	println((Item(3)).str())
	println(Item(3).str())
	println((Item(3)) == (Item(3)))
	list := [Item(1), Item('b')]
	println(list.len)
	println(list[1].kind())
	x := if list.len > 1 { Item(4) } else { Item('c') }
	println(x.kind())
	println(unsafe { Color(1) })
}
