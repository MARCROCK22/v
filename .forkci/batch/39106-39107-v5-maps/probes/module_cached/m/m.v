module m

fn load() map[string]int {
	println('load m')
	return {
		'k': 1
	}
}

pub const x = if table['k'] == 1 { 'one' } else { 'other' }
pub const found = 'k' in table
pub const table = load()
