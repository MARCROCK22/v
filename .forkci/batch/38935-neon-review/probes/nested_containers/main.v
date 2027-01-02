type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn map_fixed() map[string][2]Id {
	return {
		'k': [Id(1), Id(2)]!
	}
}

fn map_map() map[string]map[string]Id {
	return {
		'a': {
			'b': Id(3)
		}
	}
}

fn fixed_grid() [2][2]Id {
	return [[Id(1), Id(2)]!, [Id(3), Id(4)]!]!
}

fn arr_maps() []map[string]Id {
	return [{
		'k': Id(5)
	}]
}

fn main() {
	println('${map_fixed()}')
	println('${map_map()}')
	println('${fixed_grid()}')
	println('${arr_maps()}')
	println(arr_maps().str())
}
