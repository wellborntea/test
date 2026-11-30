FROM marketsquare/robotframework-browser

COPY . /src

WORKDIR /src

CMD ["robot", "tests/test.robot"]