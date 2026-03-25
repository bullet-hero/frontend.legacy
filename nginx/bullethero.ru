server {
	listen 80;
	server_name bullethero.ru www.bullethero.ru;

	# Redirect all traffic to bullethero.space
	return 301 https://bullethero.space$request_uri;
}
