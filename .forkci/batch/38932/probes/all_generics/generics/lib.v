module generics

pub struct Item {
pub:
	n int
}

pub fn deep(x Item) Item {
	return helper(x)
}

fn helper(x Item) Item {
	return Item{x.n.str().repeat(2).int()}
}
