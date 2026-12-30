module m

fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

pub const table = load()
pub const x = table['k']
