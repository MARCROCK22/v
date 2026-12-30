struct Name {
	s string
}

fn (a Name) == (b Name) bool {
	return a.s.to_lower() == b.s.to_lower()
}

type Nick = Name

struct App {
	v Nick
	a []Name
	o ?Name
}

fn mk(s string) Name {
	return Name{'${s}x'}
}

fn app(s string) App {
	return App{Nick(mk(s)), [mk(s)], mk(s)}
}

fn main() {
	// USED: _ = mk('a') == mk('b')
	for i in 0 .. 3 {
		x, y, z := app('A${i}'), app('a${i}'), app('b${i}')
		$for f in App.fields {
			r := x.$(f.name) == y.$(f.name)
			s := x.$(f.name) == z.$(f.name)
			println('${f.name} ${r} ${s}')
		}
		println(x.v.s + y.v.s)
	}
}
