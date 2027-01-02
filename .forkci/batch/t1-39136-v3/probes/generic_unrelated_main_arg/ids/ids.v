module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show_with[T](v T, seven int) {
	_ = v
	m := match seven {
		7 { Id(7) }
		else { Id(1) }
	}
	u := unsafe { Id(8) }
	println(m)
	println(u)
}
