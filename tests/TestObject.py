class TestObject:
    def __init__(self, address, port):
        self._address = address
        self._port = port
        self._authenticated = False
        self._users = [{"username": "abc", "user_id": 1}, {"username": "def", "user_id": 2}]
        self._server_version = "1.3"

    def authenticate(self, login, password):
        if login == "abc":
            if password == "123":
                self._authenticated = True
                return "Nice"
        return ""

    def authenticated(func):
        def check_auth(self):
            if self._authenticated:
                return func()
            else:
                return "Not authenticated!"

    @authenticated
    def get_user_name(self, user_id):
        return [user["username"] for user in self._users if user["user_id"] == user_id]

    @authenticated
    def get_user_id(self, username):
        return [user["user_id"] for user in self._users if user["username"] == username]

    @authenticated
    def get_server_version(self):
        return self._server_version