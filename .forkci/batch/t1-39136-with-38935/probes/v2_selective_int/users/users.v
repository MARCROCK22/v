module users

import ids { Id }

fn text(x Id) string {
	return '${x}'
}

fn next(n int) Id {
	return Id(n + 1)
}

pub fn show() {
	println(text(Id(7)))
	y := next(7)
	println(y)
	z := match int(y) {
		8 { Id(9) }
		else { Id(1) }
	}
	println(z)
}
