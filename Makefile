.PHONY: build run docker-build clean

build:
	mvn clean package -DskipTests

run:
	MONGO_URL=mongodb://localhost:27017/orders AMQP_HOST=localhost mvn spring-boot:run

docker-build:
	docker build -t 633788536644.dkr.ecr.us-east-1.amazonaws.com/orders .

clean:
	mvn clean
