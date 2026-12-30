module m

pub const size = $if big ? { 8 } $else { 4 }

pub const twice = size * 2 + 1

pub enum Own {
	a = size
}
