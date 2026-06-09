include .env
export

DB_URL=postgres://$(DB_USER):$(DB_PASSWORD)@$(DB_HOST):$(DB_PORT)/$(DB_NAME)?sslmode=$(DB_SSLMODE)

migrate-up:
	migrate -path ./migrations -database "$(DB_URL)" up

migrate-down:
	migrate -path ./migrations -database "$(DB_URL)" down 1

migrate-drop:
	migrate -path ./migrations -database "$(DB_URL)" drop -f

migrate-status:
	migrate -path ./migrations -database "$(DB_URL)" version

run:
	go run ./cmd/api
