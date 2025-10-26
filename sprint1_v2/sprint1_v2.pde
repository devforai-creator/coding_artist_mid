// Sprint 1 (수정본): 캐릭터 통합 및 시작 버튼
// 시작 버튼을 누르면 N마리 쥐, 1마리 악마, 1마리 춘식이가 랜덤 위치에 나타남

// 쥐 배열
int N = 5; // 쥐의 개수
float[] mouseX_arr, mouseY_arr, mouseD_arr;

// 악마와 춘식이 (각 1마리)
float devilX, devilY, devilD;
float choonsikX, choonsikY, choonsikD;

int state = 0; // 0: Ready, 1: Show characters

void setup() {
  size(800, 600);
  textSize(32);
  textAlign(CENTER, CENTER);
  
  // 배열 초기화
  mouseX_arr = new float[N];
  mouseY_arr = new float[N];
  mouseD_arr = new float[N];
  
  // 캐릭터 크기 초기화
  for (int i = 0; i < N; i++) {
    mouseD_arr[i] = 1;
  }
  devilD = 1;
  choonsikD = 1;
}

void draw() {
  background(220, 240, 255);
  
  if (state == 0) {
    // Ready 상태: 시작 버튼 표시
    showStartButton();
  } else if (state == 1) {
    // 캐릭터들 표시
    // N마리 쥐 그리기
    for (int i = 0; i < N; i++) {
      mouse(mouseX_arr[i], mouseY_arr[i], mouseD_arr[i]);
    }
    
    // 악마와 춘식이 그리기
    devil(devilX, devilY, devilD);
    choonsik(choonsikX, choonsikY, choonsikD);
    
    // Display character info
    fill(0);
    textSize(20);
    textAlign(LEFT, TOP);
    text("Mice: " + N, 10, 10);
    text("Devil: 1", 10, 40);
    text("Choonsik (Player): 1", 10, 70);
  }
}

void showStartButton() {
  fill(100, 200, 100);
  rect(300, 250, 200, 100);
  fill(255);
  text("Start", 400, 300);
}

void mouseClicked() {
  if (state == 0) {
    // 시작 버튼 영역 클릭 확인
    if (mouseX > 300 && mouseX < 500 && mouseY > 250 && mouseY < 350) {
      // N마리 쥐 랜덤 위치 설정
      for (int i = 0; i < N; i++) {
        mouseX_arr[i] = random(100, width - 100);
        mouseY_arr[i] = random(100, height - 100);
      }
      
      // 악마 랜덤 위치
      devilX = random(100, width - 100);
      devilY = random(100, height - 100);
      
      // 춘식이 랜덤 위치
      choonsikX = random(100, width - 100);
      choonsikY = random(100, height - 100);
      
      state = 1;
    }
  }
}

// ===== 캐릭터 함수들 =====

void mouse(float x, float y, float d) {
  // 머리(삼각형)
  fill(200, 200, 200);
  triangle(x - 15*d, y - 15*d, x + 15*d, y - 15*d, x, y + 15*d);
  
  // 귀
  fill(150, 150, 150);
  circle(x - 20*d, y - 20*d, 17.5*d);
  circle(x + 20*d, y - 20*d, 17.5*d);
  
  // 눈(흰자)
  fill(255);
  circle(x - 5*d, y - 10*d, 10*d);
  circle(x + 5*d, y - 10*d, 10*d);
  
  // 동공
  fill(0);
  circle(x - 5*d, y - 10*d, 1*d);
  circle(x + 5*d, y - 10*d, 1*d);
  
  // 코
  fill(255, 182, 193);
  circle(x, y + 15*d, 10*d);
  
  // 수염
  stroke(0);
  line(x - 5*d, y + 5*d, x - 15*d, y + 0*d);
  line(x - 5*d, y + 5*d, x - 15*d, y + 5*d);
  line(x - 5*d, y + 5*d, x - 15*d, y + 10*d);
  
  line(x + 5*d, y + 5*d, x + 15*d, y + 0*d);
  line(x + 5*d, y + 5*d, x + 15*d, y + 5*d);
  line(x + 5*d, y + 5*d, x + 15*d, y + 10*d);
  noStroke();
}

void devil(float x, float y, float d) {
  fill(255, 100, 0);
  stroke(190, 0, 0);
  strokeWeight(8);
  quad(x-30*d, y-12*d, x-12*d, y-6*d, x-12*d, y, x-30*d, y-6*d);
  quad(x+12*d, y-6*d, x+30*d, y-12*d, x+30*d, y-6*d, x+12*d, y);
  arc(x-30*d, y-9*d, 6*d, 6*d, PI/2, PI*3/2);
  arc(x+30*d, y-9*d, 6*d, 6*d, -PI/2, PI/2);
  quad(x-12*d, y-6*d, x+12*d, y-6*d, x+18*d, y+18*d, x-18*d, y+18*d);
  rect(x-18*d, y+18*d, 12*d, 18*d);
  rect(x+6*d, y+18*d, 12*d, 18*d);
  noStroke();
  fill(0, 0, 0);
  arc(x-6*d, y-29*d, 17*d, 17*d, PI*3/4, PI*5/4);
  arc(x+6*d, y-29*d, 17*d, 17*d, PI*-1/4, PI*1/4);
  stroke(0, 0, 0);
  strokeWeight(8);
  fill(0, 0, 0);
  circle(x, y-15*d, 30*d);
  noStroke();
  fill(255, 100, 0);
  circle(x, y-12.78*d, 22.5*d);
  fill(180, 0, 0);
  arc(x, y-12*d, 15*d, 12*d, 0, PI);
  fill(220, 0, 150);
  arc(x-3.78*d, y-18*d, 6.36*d, 6.36*d, PI*1/4, PI*5/4);
  arc(x+3.72*d, y-18*d, 6.36*d, 6.36*d, PI*-1/4, PI*3/4);
  fill(250, 250, 250);
  noStroke();
  beginShape();
  vertex(x-17.35*d, y+24*d);
  vertex(x-12*d, y+30*d);
  vertex(x-6.65*d, y+24*d);
  vertex(x-6.65*d, y+35.35*d);
  vertex(x-17.35*d, y+35.35*d);
  endShape(CLOSE);
  beginShape();
  vertex(x+6.65*d, y+24*d);
  vertex(x+12*d, y+30*d);
  vertex(x+17.35*d, y+24*d);
  vertex(x+17.35*d, y+35.35*d);
  vertex(x+6.65*d, y+35.35*d);
  endShape(CLOSE);
}

void choonsik(float x, float y, float d) {
  fill(252, 202, 87);
  ellipse(x-45*d, y-50*d, 25*d, 20*d);
  ellipse(x+45*d, y-50*d, 25*d, 20*d);
  ellipse(x, y, 150*d, 130*d);
  
  fill(0);
  circle(x-20*d, y-10*d, 10*d);
  circle(x+20*d, y-10*d, 10*d);
  
  noStroke();
  fill(253, 139, 109);
  circle(x-32*d, y+15*d, 30*d);
  circle(x+34*d, y+15*d, 30*d);
  
  stroke(0);
  strokeWeight(d*3);
  fill(255);
  arc(x+1*d, y+15*d, 40*d, 28*d, PI, 2*PI);
  arc(x-9*d, y+15*d, 20*d, 16*d, 0, PI);
  arc(x+11*d, y+15*d, 20*d, 16*d, 0, PI);
  
  stroke(0);
  line(x-25*d, y+5*d, x-18*d, y+10*d);
  line(x-25*d, y+22*d, x-18*d, y+17*d);
  line(x+20*d, y+10*d, x+27*d, y+5*d);
  line(x+20*d, y+17*d, x+27*d, y+22*d);
  strokeWeight(1);
  noStroke();
}
