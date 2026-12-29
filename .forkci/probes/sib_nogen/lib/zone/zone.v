module zone

struct State {
mut:
	label  string
	number ?int
}

pub struct Shared {
pub mut:
	label string
	id    int
}

enum Mode {
	off
	slow
	fast
}

interface Reader {
	read_zone() string
}

type Num = string

struct Box[T] {
	label string
	item  T
}

const state = &State{
	label: 'zone'
}

fn helper() string {
	return 'zone'
}

pub fn number() int {
	mut s := unsafe { state }
	return s.number or {
		s.number = 2
		helper().len - 2
	}
}

pub fn shared_value() Shared {
	return Shared{
		label: 'imported'
		id:    7
	}
}

pub fn mode() int {
	return int(Mode.fast)
}
