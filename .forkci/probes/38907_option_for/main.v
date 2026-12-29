struct Command {
	n int
}

fn (a Command) == (b Command) bool {
	return a.n % 10 == b.n % 10
}

struct Wrap {
	c Command
}

struct Box[T] {
	c T
}

type Sum = Command | int
type Al = Command

struct App {
	v ?Command
}

fn main() {
	x := App{?Command(Command{2})}
	y := App{?Command(Command{12})}
	$for f in App.fields { println(x.$(f.name) == y.$(f.name)) println(x.$(f.name) != y.$(f.name)) }
}
