.PHONY: setup seed dev test

setup:
	cd backend && python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt
	cd frontend && npm install

seed:
	cd backend && python3 -m scripts.seed_synthetic --n 400

dev:
	@echo "Starting backend and frontend..."
	(cd backend && . .venv/bin/activate && uvicorn app.main:app --reload --port 8000) & \
	(cd frontend && npm run dev -- --port 5173) & \
	wait

test:
	cd backend && python3 -m unittest discover -s tests -v
