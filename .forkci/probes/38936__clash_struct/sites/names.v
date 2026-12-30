module sites

struct Local {
	size int = 6
}

const shape = Local{}

pub fn own() string {
	return shape.str().split_into_lines()[0]
}
