FROM marketsquare/robotframework-browser

COPY .

CMD ["robot", "tests/test.robot"]