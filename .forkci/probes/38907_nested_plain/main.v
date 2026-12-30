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
	v Wrap
}

fn main() {
	x := App{Wrap{Command{2}}}
	y := App{Wrap{Command{12}}}
	println(x.v == y.v) println(x.v != y.v)
}
