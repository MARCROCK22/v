module calc

pub const show = show_it

pub type Value = int | string

fn show_it(v Value) string {
	return match v {
		int { 'int ${v}' }
		string { 'string ${v}' }
	}
}
