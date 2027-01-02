module ids

pub type Base = int

pub fn (b Base) str() string {
	return 'ids-base(${int(b)})'
}

pub type Derived = Base

pub type DerivedOwn = Base

pub fn (d DerivedOwn) str() string {
	return 'ids-own(${int(d)})'
}

pub fn run() {
	a := Derived(7)
	b := DerivedOwn(8)
	println(a)
	println(b)
}
