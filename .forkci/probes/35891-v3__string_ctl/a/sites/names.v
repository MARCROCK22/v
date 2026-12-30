module sites

const other = 'own'

pub fn own() string {
	return other.reverse() + other.len.str() + other.repeat(2)
}
