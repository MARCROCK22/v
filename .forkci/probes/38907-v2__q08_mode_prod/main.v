struct Command {
	n int
}

fn (a Command) == (b Command) bool {
	return a.n % 10 == b.n % 10
}

struct App {
	cmd Command
}

fn main() {
	x, y, z := App{Command{2}}, App{Command{12}}, App{Command{3}}
	$for f in App.fields {
		println(x.$(f.name) == y.$(f.name))
		println(x.$(f.name) == z.$(f.name))
	}
}
