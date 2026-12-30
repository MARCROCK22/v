fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const x = if get('k') == 1 { 'one' } else { 'other' }

fn get(key string) int {
	return if key in table { table[key] } else { 0 }
}

const table = load()

fn main() {
	println(x)
}
