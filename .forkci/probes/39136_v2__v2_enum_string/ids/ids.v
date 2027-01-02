module ids

pub enum Id {
	red
	blue
}

fn text(x Id) string {
	return '${x} ${int(x)}'
}

fn other(x Id) Id {
	return match x {
		.red { .blue }
		.blue { .red }
	}
}

pub fn show() {
	println(text(.blue))
	y := other(.red)
	println(y)
	z := unsafe { Id(1) }
	println('${z}')
	w := match z {
		.blue { Id.red }
		else { Id.blue }
	}
	println(w)
}
