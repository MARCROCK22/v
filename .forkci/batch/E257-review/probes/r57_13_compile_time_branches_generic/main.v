struct Base {
mut:
	n int
}

struct Fixed {
	x int
}

struct Moving {
mut:
	x int
}

fn change[T](mut item T) {
	$if T is Fixed {
		println('fixed ${item.x}')
	} $else $if T is Base {
		item.n = 6
	} $else {
		item.x = 7
	}
}

fn main() {
	mut fixed := Fixed{
		x: 1
	}
	change(mut fixed)
	mut base := Base{}
	change(mut base)
	println(base.n)
	mut moving := Moving{}
	change(mut moving)
	println(moving.x)
}
