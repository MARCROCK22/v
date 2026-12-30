@[has_globals]
module config

pub struct Big {
pub:
	wide int
	tall int
}

__global state = Big{}

pub fn show() {
	$for field in state.fields {
		println(field.name)
	}
}
