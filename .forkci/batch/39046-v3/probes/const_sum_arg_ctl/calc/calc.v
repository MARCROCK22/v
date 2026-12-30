module calc

type Value = int | string

const inc = show

fn show(v Value) string {
	return match v {
		int { 'int ${v}' }
		string { 'string ${v}' }
	}
}

pub fn get() string {
	return inc(1) + ' ' + inc('b')
}
