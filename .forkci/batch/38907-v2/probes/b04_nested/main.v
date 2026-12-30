struct Command {
	n int
}

fn (a Command) == (b Command) bool {
	return a.n % 10 == b.n % 10
}

type Sum = Command | int
type Al = Command

struct Emb {
	Command
	x int
}

struct Deep {
	arr  []Command
	fix  [2]Command
	m    map[string][]Command
	o    ?Command
	s    Sum
	al   Al
	e    Emb
	opts ?[]Command
}

fn mk(n int) Deep {
	return Deep{
		arr:  [Command{n}]
		fix:  [Command{n}, Command{n}]!
		m:    {
			'a': [Command{n}]
		}
		o:    Command{n}
		s:    Command{n}
		al:   Al(Command{n})
		e:    Emb{Command{n}, 1}
		opts: [Command{n}]
	}
}

fn main() {
	// USED: _ = Command{1} == Command{3}
	println(mk(2) == mk(12))
	println(mk(2) != mk(12))
	println(mk(2) == mk(3))
	x, y := mk(2), mk(12)
	$for f in Deep.fields {
		r0 := x.$(f.name) == y.$(f.name)
		r1 := x.$(f.name) != y.$(f.name)
		println('${f.name} ${r0} ${r1}')
	}
}
