module zoo

pub interface Animal {
	legs() int
}

pub struct Wolf {
pub:
	teeth int
}

pub fn (w Wolf) legs() int {
	return 4
}

pub struct Bear {
pub:
	weight int
}

pub fn (b Bear) legs() int {
	return 4
}

pub fn kind(a ?Animal) string {
	if a != none {
		return match a {
			Wolf { 'zoo wolf ${a.teeth}' }
			Bear { 'zoo bear ${a.weight}' }
			else { 'other' }
		}
	}
	return 'none'
}
