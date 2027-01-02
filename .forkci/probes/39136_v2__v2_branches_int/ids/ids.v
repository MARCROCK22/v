module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn next(n int) Id {
	return Id(n + 1)
}

pub fn show() {
	n := next(0)
	a := match int(n) {
		1 { next(4) }
		else { Id(1) }
	}
	println(a)
	b := match true {
		int(n) == 1 {
			if int(n) > 5 { Id(2) } else { Id(6) }
		}
		else {
			Id(1)
		}
	}
	println('${b}')
	c := if int(n) == 1 {
		match int(n) {
			1 { Id(7) }
			else { Id(1) }
		}
	} else {
		Id(1)
	}
	println(c)
	d := unsafe { Id(8) }
	println(d)
	e := unsafe { next(8) }
	println(e)
	println(match int(n) {
		1 { Id(10) }
		else { Id(1) }
	})
}
