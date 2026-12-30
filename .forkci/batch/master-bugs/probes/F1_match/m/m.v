module m

pub struct Box {
pub:
	v int = match 7 {
		7 { 1 }
		else { 2 }
	}
}
