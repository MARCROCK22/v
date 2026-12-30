module m

pub struct Box {
pub:
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

pub fn make() Box {
	return Box{}
}
