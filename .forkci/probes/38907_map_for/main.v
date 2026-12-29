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
	v map[string]Command
}

fn main() {
	x := App{{"a": Command{2}}}
	y := App{{"a": Command{12}}}
	$for f in App.fields { println(x.$(f.name) == y.$(f.name)) println(x.$(f.name) != y.$(f.name)) }
}
