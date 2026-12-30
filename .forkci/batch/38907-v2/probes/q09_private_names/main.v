import lib

struct App {
	v lib.Key
}

fn main() {
	// USED: _ = lib.key(1) == lib.key(2)
	x, y, z := App{lib.key(2)}, App{lib.key(12)}, App{lib.key(3)}
	$for f in App.fields {
		println(x.$(f.name) == y.$(f.name))
		println(x.$(f.name) == z.$(f.name))
	}
}
