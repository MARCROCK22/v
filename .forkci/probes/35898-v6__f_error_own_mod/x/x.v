module x

pub fn f() bool {
	e := Error{}
	return e.code() == 0
}
