module sites

const shape = 'own'

pub fn own() string {
	return shape.str().split_into_lines()[0]
}
