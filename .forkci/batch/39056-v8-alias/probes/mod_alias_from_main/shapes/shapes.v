module shapes

pub struct Host {
	offset int
}

pub struct User {
	Host
}

pub type Alias = User

pub fn (r User) tagged[T](x T) string {
	return 'user ${x} ${T.name}'
}

pub fn (r Alias) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}
