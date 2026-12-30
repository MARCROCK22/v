module m

pub struct Box0 {
pub:
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 100
		}
		return f()
	}
}

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		text := 'abc'
		k := f64(n)
		f := fn [k, text] () int {
			return int(k) + text.len - 3 + 200
		}
		return f()
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 300
		}
		return f()
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		text := 'abc'
		k := f64(n)
		f := fn [k, text] () int {
			return int(k) + text.len - 3 + 400
		}
		return f()
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 500
		}
		return f()
	}
}

pub struct Box5 {
pub:
	v fn (int) int = fn (n int) int {
		text := 'abc'
		k := f64(n)
		f := fn [k, text] () int {
			return int(k) + text.len - 3 + 600
		}
		return f()
	}
}

pub struct Box6 {
pub:
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 700
		}
		return f()
	}
}

pub struct Box7 {
pub:
	v fn (int) int = fn (n int) int {
		text := 'abc'
		k := f64(n)
		f := fn [k, text] () int {
			return int(k) + text.len - 3 + 800
		}
		return f()
	}
}
