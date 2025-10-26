void heart(float x, float y, float d){
  noStroke();
  fill(255, 0, 0);
  triangle(x, y, x+2*d, y, x+d, y+d);
  arc(x+d/2, y, d, d, PI, 2*PI);
  arc(x+d*1.5, y, d, d, PI, 2*PI);
}
