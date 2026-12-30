module first

pub type Value = string | int

pub fn name(v Value) string {
	return match v {
		string { 'string' }
		int { 'int' }
	}
}
