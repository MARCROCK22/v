module zone

pub struct State {
	n int
}

pub struct Shared {
	m int
}

pub fn (s Shared) where() string {
	return '${@STRUCT} ${@METHOD} ${@FN} ${@MOD}'
}

pub fn names() string {
	return '${typeof(State{}).name} ${typeof(Shared{}).name} ${@MOD} ${@FN} ${@METHOD}'
}
