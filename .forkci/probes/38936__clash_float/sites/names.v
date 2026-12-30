module sites

const shape = 4.5

pub fn own() string {
	return shape.str().split_into_lines()[0]
}
