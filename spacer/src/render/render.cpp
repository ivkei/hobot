#include"render.h"

float Renderer::_move = 0;
bool Renderer::_toSwapBuffers = false;

void Renderer::Render(const hobot::Renderer& renderer, Field& field, Asteroids& asteroids, Ship& ship, Projectiles& projectiles, float deltaSeconds){
  //Background
  renderer.Clear(field.backgroundColor);

  _move+=deltaSeconds;
  srand(0);
  for (int i = 0; i < 300; i++){
    auto pos = hobot::Vec2((rand() % 100000), (rand() % 100000)) + 50*_move*field.starVelocity*(float)(rand() % 100 + 1);
    pos.x = ((int)pos.x % 100000)/50000.0f-1.0f;
    pos.y = ((int)pos.y % 100000)/50000.0f-1.0f;

    hobot::Reg starReg{pos, 0.005f, (rand() % 7) + 4, {1,1,1,1}, {1,1,1,1}, 0};
    renderer.Submit(starReg.VertexData(), starReg.IndexData());
  }
  hobot::Reg sunReg{{0, 0}, 0.3f, 75, {1.0f, 0.8f, 0.5f, 1.0f}, {0.9f, 0.4f, 0.1f, 1.0f}, 0};
  renderer.Submit(sunReg.VertexData(), sunReg.IndexData());

  //Projectiles
  for (auto& projectile : projectiles.projectiles){
    hobot::Reg projReg{projectile.pos, projectiles.radius, projectiles.edges, projectiles.color, projectiles.color, 0};
    renderer.Submit(projReg.VertexData(), projReg.IndexData());
  }

  //Asteroids
  for (auto& asteroid : asteroids.asteroids){
    hobot::Reg asteroidReg{asteroid.pos, asteroid.radius, asteroid.edges, asteroids.asteroidColor, asteroids.asteroidColor, asteroid.rotation};
    renderer.Submit(asteroidReg.VertexData(), asteroidReg.IndexData());
  }

  //Ship
  hobot::Vec2 pos1 = ship.pos+(ship.direction*0.02f);
  hobot::Vec2 pos2 = ship.pos+(hobot::Vec2{-ship.direction.y, ship.direction.x}*0.03f+((-ship.direction)*0.025f)); //Perpendiculars (rotation)
  hobot::Vec2 pos3 = ship.pos+(hobot::Vec2{ship.direction.y, -ship.direction.x}*0.03f+((-ship.direction)*0.025f));
  hobot::Vec2 pos4 = ship.pos+(-ship.direction*0.01f);

  hobot::Quad shipQuad{pos2,pos1,pos4,pos3,ship.color,ship.color,ship.color,ship.color};
  renderer.Submit(shipQuad.VertexData(), shipQuad.IndexData());


  renderer.Render();
  _toSwapBuffers = true;
}
