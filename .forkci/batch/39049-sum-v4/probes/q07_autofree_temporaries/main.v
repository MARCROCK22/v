struct Name {
	s string
}

type Nick = Name

fn (a Name) == (b Name) bool {
	return a.s.to_lower() == b.s.to_lower()
}

fn mk(s string) Nick {
	return Nick(Name{'${s}x'})
}

fn main() {
	// USED: _ = Name{'a'} == Name{'b'}
	for i in 0 .. 3 {
		println(mk('A${i}') == mk('a${i}'))
		println(mk('A${i}') != mk('b${i}'))
	}
}
