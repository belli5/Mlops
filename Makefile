install:
	pip install --upgrade pip &&\
	pip install -r requirements.txt

format:
	black * .py
lint:
	flake8 . --count --select=E9,F63,F7,F82 --show

test:
	pytest -v

all: install lint test