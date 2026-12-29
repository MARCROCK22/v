module sum_mod

// Any is the namesake sum type used by the regression fixture.
pub type Any = int | string

// describe reports which Any variant it receives.
pub fn describe(a Any) string {
	return match a {
		int { 'int' }
		string { 'string' }
	}
}

pub type Choice = string | int

pub type Mixed = string | int

pub type Items = string | int

pub type Box[T] = string | T

pub type Own = string | int
