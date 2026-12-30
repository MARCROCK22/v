module sites

const shape = 44

pub fn own() string {
	return shape.str().split_into_lines()[0]
}
