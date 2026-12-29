#version 330 core
layout (location = 0) out vec4 oColor;

//Constants
in vec2 vZ;
const int ITERATIONS = 100;
const float EPSILON = 1e-2;
const float ESCAPE_RADIUS = 1e+5;

//Math
vec2 cconj(vec2 z){
  return vec2(z.x, -z.y);
}
vec2 cmult(vec2 z, vec2 w){
  return vec2(z.x*w.x - z.y*w.y, z.x*w.y + z.y*w.x);
}
vec2 cdiv(vec2 z, vec2 w){
  float denom = w.x*w.x + w.y*w.y;
  return 1.0f/denom * cmult(z, cconj(w));
}
float cabs(vec2 z){
  return length(z);
}
bool epEq(vec2 z, vec2 w){
  return abs(z.x - w.x) < EPSILON && abs(z.y - w.y) < EPSILON;
}

//Coloring
vec3 palette(float t, vec3 a, vec3 b, vec3 c, vec3 d) {
    return a + b * cos(6.28318 * (c * t + d));
}

//z^3 - 1
vec2 f(vec2 z){
  return cmult(z, cmult(z, z)) + vec2(-1.0f, 0.0f);
}
vec2 Df(vec2 z){
  return 3*cmult(z, z);
}
const int n = 3;
vec2 roots[] = vec2[](
  vec2(1.0f, 0.0f),
  vec2(-0.5, sqrt(3.0f)/2.0f),
  vec2(-0.5, -sqrt(3.0f)/2.0f)
);

//z^4 - 1
//vec2 f(vec2 z){
//  vec2 z2 = cmult(z, z);
//  return cmult(z2, z2) + vec2(-1.0f, 0.0f);
//}
//vec2 Df(vec2 z){
//  return 4.0f*cmult(z, cmult(z, z));
//}
//const int n = 4;
//vec2 roots[] = vec2[](
//  vec2(1.0f, 0.0f),
//  vec2(-1.0f, 0.0f),
//  vec2(0.0f, 1.0f),
//  vec2(0.0f, -1.0f)
//);

//z^5 - 1
//vec2 f(vec2 z){
//  vec2 z2 = cmult(z, z);
//  return cmult(z, cmult(z2, z2)) + vec2(-1.0f, 0.0f);
//}
//vec2 Df(vec2 z){
//  vec2 z2 = cmult(z, z);
//  return 5.0f*cmult(z2, z2);
//}
//const int n = 5;
//vec2 roots[] = vec2[](
//  vec2(1.0f, 0.0f),
//  vec2(cos(2.0f*3.14159265f/5.0f), sin(2.0f*3.14159265f/5.0f)),
//  vec2(cos(4.0f*3.14159265f/5.0f), sin(4.0f*3.14159265f/5.0f)),
//  vec2(cos(6.0f*3.14159265f/5.0f), sin(6.0f*3.14159265f/5.0f)),
//  vec2(cos(8.0f*3.14159265f/5.0f), sin(8.0f*3.14159265f/5.0f))
//);

//z^3 - 2z + 2
//vec2 f(vec2 z){
//  return cmult(z, cmult(z, z)) - 2.0f*z + vec2(2.0f, 0.0f);
//}
//vec2 Df(vec2 z){
//  return 3.0f*cmult(z, z) + vec2(-2.0f, 0.0f);
//}
//const int n = 3;
//vec2 roots[] = vec2[](
//  vec2(-1.76929235f, 0.0f),
//  vec2(0.88464618f, 0.58974281f),
//  vec2(0.88464618f, -0.58974281f)
//);

//z^8 + 15z^4 - 16
//vec2 f(vec2 z){
//  vec2 z2 = cmult(z, z);
//  vec2 z4 = cmult(z2, z2);
//  return cmult(z4, z4) + 15.0f*z4 + vec2(-16.0f, 0.0f);
//}
//vec2 Df(vec2 z){
//  vec2 z2 = cmult(z, z);
//  vec2 z3 = cmult(z2, z);
//  vec2 z4 = cmult(z2, z2);
//  return 8.0f*cmult(z4, z3) + 60.0f*z3;
//}
//const int n = 8;
//vec2 roots[] = vec2[](
//  vec2(1.0f, 0.0f),
//  vec2(-1.0f, 0.0f),
//  vec2(0.0f, 1.0f),
//  vec2(0.0f, -1.0f),
//  vec2(sqrt(2.0f), sqrt(2.0f)),
//  vec2(-sqrt(2.0f), sqrt(2.0f)),
//  vec2(sqrt(2.0f), -sqrt(2.0f)),
//  vec2(-sqrt(2.0f), -sqrt(2.0f))
//);

void main(){
  //Rename
  vec2 z = vZ;

  oColor = vec4(0, 0, 0, 1);
  int i = 0;
  while (cabs(z) < ESCAPE_RADIUS && i < ITERATIONS){
    z = z - cdiv(f(z), Df(z));

    for (int j = 0; j < n; j++){
      if (epEq(z, roots[j]))
        oColor = vec4(palette(float(i)/float(ITERATIONS)*j,vec3(0.2,0.7,0.4),vec3(0.6,0.9,0.2),vec3(0.6,0.8,0.7),vec3(0.5,0.1,0.0)), 1);

    }

    i++;
  }
}
