module sites

const shape = [1, 2]

pub fn own() string {
	return shape.str().split_into_lines()[0]
}
