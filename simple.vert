#version 120
//
// simple.vert
//
invariant gl_Position;
attribute vec2 position;
 
void main(void)
{
  gl_Position = vec4(position, 0.0, 1.0);
}
