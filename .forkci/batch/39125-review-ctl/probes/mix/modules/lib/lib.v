module lib

// helper returns the number of the WORD
fn helper() int {
	return 1
}

struct State {
mut:
	n int
}

fn work(shared s State, i int) {
	lock s {
		s.n += i
	}
}

pub fn run(k int) int {
	shared s := State{}
	mut ts := []thread{}
	for i in 0 .. k {
		ts << spawn work(shared s, i)
	}
	ts.wait()
	return rlock s {
		s.n
	}
}

pub type Val = int | string

pub interface Namer {
	name() string
}

pub fn greet(n Namer) string {
	return 'hi ' + n.name()
}

pub enum Color {
	red
	green
}

pub fn parse(s string) !Color {
	return Color.from_string(s) or { return error('no color ${s}') }
}

pub fn pair() (int, string) {
	return helper(), 'two'
}

pub fn maybe(n int) ?string {
	if n > 0 {
		return 'some'
	}
	return none
}

pub struct P {
pub:
	x int = 4
}

pub fn (a P) + (b P) P {
	return P{
		x: a.x + b.x
	}
}

pub fn text(v Val) string {
	return match v {
		int { 'int ${v}' }
		string { 'string ${v}' }
	}
}
