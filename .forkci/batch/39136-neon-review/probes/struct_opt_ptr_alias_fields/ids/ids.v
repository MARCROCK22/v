module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub struct Bag {
pub:
	opt ?Id
	ptr &Id = unsafe { nil }
}

pub fn run() {
	v := Id(7)
	b := Bag{
		opt: v
		ptr: &v
	}
	println(b)
}
