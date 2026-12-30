module tags

pub struct Label {
pub:
	n int = 4
}

pub fn (s Label) name() string {
	return 'struct ${s.n}'
}

pub struct Outer {
	Label
pub:
	m int = 5
}

pub type Other = Label

pub fn convert[T, I](x T) I {
	return I(x)
}

pub fn collect[T, I](x T) []I {
	mut list := []I{}
	list << x
	return list
}
