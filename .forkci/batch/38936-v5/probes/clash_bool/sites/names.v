module sites

const shape = true

pub fn own() string {
	return shape.str().split_into_lines()[0]
}
