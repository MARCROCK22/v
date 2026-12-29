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
	x := App{Command{2}}
	y := App{Command{12}}
	$for f in App.fields {
		println(x.$(f.name) == y.$(f.name))
	}
}
