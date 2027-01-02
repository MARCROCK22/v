import ids

type Base = string

fn (b Base) str() string {
	return 'main-base(${string(b)})'
}

type Derived = string

fn (d Derived) str() string {
	return 'main-derived(${string(d)})'
}

type DerivedOwn = string

fn (d DerivedOwn) str() string {
	return 'main-own(${string(d)})'
}

fn main() {
	ids.run()
	println(Base('x'))
	println(Derived('y'))
	println(DerivedOwn('z'))
}
