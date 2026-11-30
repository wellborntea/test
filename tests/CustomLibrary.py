from TestObject import TestObject
from robot.api.logger import info, debug

class CustomLibrary:
    def __init__(self):
        self._connection = None
        self.session = ""
        self.login = ""
        self.password = ""

    def connect(self, address, port):
        self._connection = TestObject(address, port)
        info(self._connection)

    def disconnect(self):
        self._connection = None

    def connection(self):
        if not self._connection:
            raise SystemError("No connection established!")
        return self._connection

    def set_login_name(self, login):
        self.login = login
        info(f"User set login as '{login}'")

    def set_password(self, password):
        self.password = password
        info(f"User set password as '{password}'")

    def authenticate(self):
        self.session = self.connection.authenticate(self.login, self.password)
        if self.session:
            info(f"User authenticated.")
            debug(f"Session token is: {self.session}")

    def get_user_name(self, user_id):
        return self.connection.get_user_name(user_id)

    def get_user_id(self, username):
        return self.connection.get_user_id(username)