module http

pub struct Response {
pub:
	body int = 2
}

pub fn get() Response {
	return Response{}
}
