module mid

import other { Id }

fn show_mut(mut x Id) {
	x = Id(7)
	println(x)
	println('${x}')
}

pub fn run() {
	mut v := Id(1)
	show_mut(mut v)
}
