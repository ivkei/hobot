#include"ht_pch/pch.h"

#include"renderable.h"

namespace hobot{

Quad::Quad(hobot::Vec2 pos, hobot::Vec2 dim, hobot::Vec4 color)
: pos0(pos), pos1({pos.x+dim.x, pos.y}), pos2({pos.x, pos.y+dim.y}), pos3(pos+dim),
  col0(color), col1(color), col2(color), col3(color){
}

Quad::Quad(hobot::Vec2 pos0, hobot::Vec2 pos1, hobot::Vec2 pos2, hobot::Vec2 pos3,
       hobot::Vec4 col0, hobot::Vec4 col1, hobot::Vec4 col2, hobot::Vec4 col3)
: pos0(pos0), pos1(pos1), pos2(pos2), pos3(pos3),
  col0(col0), col1(col1), col2(col2), col3(col3){
}

std::vector<VertexData> Quad::VertexData(){
  std::vector<class VertexData> data;

  data.emplace_back(pos0, col0);
  data.emplace_back(pos1, col1);
  data.emplace_back(pos2, col2);
  data.emplace_back(pos3, col3);

  return data;
}

std::vector<unsigned int> Quad::IndexData(){
  return {0, 1, 2, 1, 2, 3};
}

std::vector<VertexData> Trig::VertexData(){
  std::vector<class VertexData> data;

  data.emplace_back(pos0, col0);
  data.emplace_back(pos1, col1);
  data.emplace_back(pos2, col2);

  return data;
}

std::vector<unsigned int> Trig::IndexData(){
  return {0, 1, 2};
}

std::vector<VertexData> Reg::VertexData(){
  std::vector<class VertexData> data;

  for (int i = 0; i < nVert; i++){
    float theta = ((float)i/(float)nVert)*2.0f*PI<float>() + rotation;
    hobot::Vec2 p{cent.x+std::cos(theta)*inrad,cent.y+std::sin(theta)*inrad};

    data.emplace_back(p, circCol);
  }

  data.emplace_back(cent, centCol);

  return data;
}

std::vector<unsigned int> Reg::IndexData(){
  std::vector<unsigned int> data;

  for (int i = 0; i < nVert; i++){
    data.push_back(nVert);
    data.push_back(i);
    data.push_back((i+1)%nVert);
  }

  return data;
}

}
