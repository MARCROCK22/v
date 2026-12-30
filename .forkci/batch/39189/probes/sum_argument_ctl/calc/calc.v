module calc

pub fn show(v Value) string {
	return show_it(v)
}

pub type Value = int | string

fn show_it(v Value) string {
	return match v {
		int { 'int ${v}' }
		string { 'string ${v}' }
	}
}
