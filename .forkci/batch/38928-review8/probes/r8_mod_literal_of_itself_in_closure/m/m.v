module m

pub struct List {
pub:
	make  fn () Json = fn () Json {
		return Json{}
	}
	sizes []int = [1, 2].map(it + 1)
}

pub type Json = List | int

pub struct Item {
pub:
	n    int
	json Json = Json{}
}
