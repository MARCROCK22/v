@[has_globals]
module one

pub struct State {
pub:
	first int
}

__global state = State{}

pub fn show[T](_ T) {
	$for field in state.fields {
		println(field.name)
	}
}
