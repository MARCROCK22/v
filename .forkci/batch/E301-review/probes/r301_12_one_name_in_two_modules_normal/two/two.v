@[has_globals]
module two

pub struct State {
pub:
	second int
}

__global state = State{}

pub fn show[T](_ T) {
	$for field in state.fields {
		println(field.name)
	}
}
