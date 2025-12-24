# Operações:
#		- all: compilar tudo
#       - 'arquivo'.o: compila o arquivo e seus dependetes de novo
#       - clean: deleta todos *.o e executavel
#       - exec: executa o programa

ARGS=-std=c++17 -O2 -Wall
OBJS=main.o Game.o Screen.o CollisionManager.o Groupings.o Player01.o Player02.o Enemy01.o Enemy02.o Enemy03.o Obstacle01.o Obstacle02.o Obstacle03.o Obstacle.o Platform.o Enemy.o Player.o LifeBar.o Projectile.o Character.o CollidingEntity.o Entity.o GraphicManager.o
LIBSFML=-L./SFML -lsfml-graphics -lsfml-window -lsfml-system

all: main.o
	g++ $(OBJS) $(LIBSFML) -o main

main.o: Game.o
	g++ $(ARGS) -c main.cpp -o main.o

Game.o: Screen.o
	g++ $(ARGS) -c Game.cpp -o Game.o

Screen.o: CollisionManager.o
	g++ $(ARGS) -c Screen.cpp -o Screen.o

CollisionManager.o: Groupings.o
	g++ $(ARGS) -c CollisionManager.cpp -o CollisionManager.o

Groupings.o: Player01.o Player02.o Enemy01.o Enemy02.o Enemy03.o Obstacle01.o Obstacle02.o Obstacle03.o Platform.o
	g++ $(ARGS) -c Groupings.cpp -o Groupings.o

Player01.o: Player.o
	g++ $(ARGS) -c Player01.cpp -o Player01.o

Player02.o: Player.o
	g++ $(ARGS) -c Player02.cpp -o Player02.o

Enemy01.o: Enemy.o
	g++ $(ARGS) -c Enemy01.cpp -o Enemy01.o

Enemy02.o: Enemy.o
	g++ $(ARGS) -c Enemy02.cpp -o Enemy02.o

Enemy03.o: Enemy.o
	g++ $(ARGS) -c Enemy03.cpp -o Enemy03.o

Obstacle01.o: Obstacle.o
	g++ $(ARGS) -c Obstacle01.cpp -o Obstacle01.o

Obstacle02.o: Obstacle.o
	g++ $(ARGS) -c Obstacle02.cpp -o Obstacle02.o

Obstacle03.o: Obstacle.o
	g++ $(ARGS) -c Obstacle03.cpp -o Obstacle03.o

Platform.o: Obstacle.o
	g++ $(ARGS) -c Platform.cpp -o Platform.o

Obstacle.o: CollidingEntity.o
	g++ $(ARGS) -c Obstacle.cpp -o Obstacle.o

Enemy.o: Character.o
	g++ $(ARGS) -c Enemy.cpp -o Enemy.o

Player.o: LifeBar.o Projectile.o
	g++ $(ARGS) -c Player.cpp -o Player.o

LifeBar.o: Character.o
	g++ $(ARGS) -c LifeBar.cpp -o LifeBar.o

Projectile.o: Character.o
	g++ $(ARGS) -c Projectile.cpp -o Projectile.o

Character.o: CollidingEntity.o
	g++ $(ARGS) -c Character.cpp -o Character.o

CollidingEntity.o: Entity.o
	g++ $(ARGS) -c CollidingEntity.cpp -o CollidingEntity.o

Entity.o: GraphicManager.o
	g++ $(ARGS) -c Entity.cpp -o Entity.o

GraphicManager.o:
	g++ $(ARGS) -c GraphicManager.cpp -o GraphicManager.o

##################

exec:
	@./main || echo "Falhou na execução!!!"

clean:
	rm -rf *.o main
