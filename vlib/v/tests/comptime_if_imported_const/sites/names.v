module sites

// The other file of the module imports a module of this name.
const shape = 44

pub fn own_constant() int {
	mut value := 0
	$if shape == 44 {
		value = shape + 1
	}
	return value
}
