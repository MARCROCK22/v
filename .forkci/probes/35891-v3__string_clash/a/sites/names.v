module sites

const shape = 'own'

pub fn own() string {
	return shape.reverse() + shape.len.str() + shape.repeat(2)
}
