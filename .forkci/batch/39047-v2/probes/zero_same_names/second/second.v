module second

pub type Value = int | string

pub fn name(v Value) string {
	return match v {
		int { 'int' }
		string { 'string' }
	}
}
