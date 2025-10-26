// Sprint 2: 게임 플레이 MVP
// 춘식이(플레이어)를 조작하여 쥐를 잡는 게임

// 쥐 배열
int N = 3; // 쥐의 개수 (시작 값을 3으로 낮춤)
int maxN = 10; // 최대 쥐 개수
float[] mouseX_arr, mouseY_arr, mouseD_arr;
float[] vx, vy; // 쥐들의 속도
boolean[] caught; // 쥐가 잡혔는지

// 악마
float devilX, devilY, devilD;
float devilSpeed = 1.5; // 악마 속도

// 춘식이 (플레이어)
float choonsikX, choonsikY, choonsikD;

// 게임 변수
int state = 0; // 0: Ready, 1: Playing, 2: GameOver
int score = 0; // 잡은 쥐 개수
int health = 3; // 체력 (하트 개수)
boolean victory = false; // 승리 여부

void setup() {
  size(800, 600);
  textSize(32);
  textAlign(CENTER, CENTER);
  
  // 배열 초기화 (최대 크기로)
  mouseX_arr = new float[maxN];
  mouseY_arr = new float[maxN];
  mouseD_arr = new float[maxN];
  vx = new float[maxN];
  vy = new float[maxN];
  caught = new boolean[maxN];
  
  // 캐릭터 크기 초기화
  for (int i = 0; i < maxN; i++) {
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
    // Playing 상태
    moveMice(); // 쥐들 움직이기
    moveDevil(); // 악마 움직이기 (새로 추가)
    checkCatch(); // 충돌 감지
    checkDevilCollision(); // 악마와 충돌 체크 (새로 추가)
    
    // N마리 쥐 그리기
    for (int i = 0; i < N; i++) {
      if (!caught[i]) { // 잡히지 않은 쥐만 그림
        mouse(mouseX_arr[i], mouseY_arr[i], mouseD_arr[i]);
      }
    }
    
    // 악마와 춘식이 그리기
    devil(devilX, devilY, devilD);
    choonsik(choonsikX, choonsikY, choonsikD);
    
    // UI 표시
    displayUI();
    
    // 게임 종료 조건 체크
    if (health <= 0) {
      victory = false;
      state = 2; // GameOver
    } else if (score >= N) {
      victory = true;
      state = 2; // GameOver (승리)
    }
  } else if (state == 2) {
    // GameOver 상태
    showGameOver();
  }
}

void showStartButton() {
  fill(100, 200, 100);
  rect(300, 250, 200, 100);
  fill(255);
  text("Start", 400, 300);
}

void showGameOver() {
  // 배경을 반투명하게
  fill(0, 0, 0, 150);
  rect(0, 0, width, height);
  
  // GameOver 박스
  if (victory) {
    fill(100, 255, 100); // 승리 시 초록색
  } else {
    fill(255, 100, 100); // 패배 시 빨간색
  }
  rect(250, 200, 300, 200);
  
  // 텍스트
  fill(255);
  textSize(36);
  textAlign(CENTER, CENTER);
  if (victory) {
    text("Victory!", 400, 250);
  } else {
    text("Game Over", 400, 250);
  }
  
  textSize(24);
  text("Score: " + score + " / " + N, 400, 300);
  
  textSize(20);
  text("Click to continue", 400, 350);
}

void displayUI() {
  fill(0);
  textSize(24);
  textAlign(LEFT, TOP);
  text("Score: " + score + " / " + N, 10, 10);
  
  // 체력 표시 (하트)
  textSize(16);
  text("Health: ", 10, 80);
  for (int i = 0; i < health; i++) {
    heart(100 + i * 25, 90, 5);
  }
  
  // 조작 안내
  text("Drag Choonsik to catch mice!", 10, 50);
}

void moveMice() {
  for (int i = 0; i < N; i++) {
    if (!caught[i]) { // 잡히지 않은 쥐만 움직임
      mouseX_arr[i] += vx[i];
      mouseY_arr[i] += vy[i];
      
      // 벽에 부딪히면 튕김
      if (mouseX_arr[i] < 30 || mouseX_arr[i] > width - 30) {
        vx[i] = -vx[i];
      }
      if (mouseY_arr[i] < 30 || mouseY_arr[i] > height - 30) {
        vy[i] = -vy[i];
      }
    }
  }
}

void checkCatch() {
  for (int i = 0; i < N; i++) {
    if (!caught[i]) { // 아직 안 잡힌 쥐만 체크
      // 춘식이와 쥐 사이의 거리 계산
      float distance = dist(choonsikX, choonsikY, mouseX_arr[i], mouseY_arr[i]);
      
      // 충돌 판정 (춘식이가 크니까 넉넉하게)
      if (distance < 80) {
        caught[i] = true;
        score++;
      }
    }
  }
}

void moveDevil() {
  // 악마가 춘식이를 추적
  float dx = choonsikX - devilX;
  float dy = choonsikY - devilY;
  float distance = sqrt(dx*dx + dy*dy);
  
  if (distance > 0) {
    // 정규화하여 일정한 속도로 이동
    devilX += (dx / distance) * devilSpeed;
    devilY += (dy / distance) * devilSpeed;
  }
}

void checkDevilCollision() {
  // 악마와 춘식이 충돌 체크
  float distance = dist(choonsikX, choonsikY, devilX, devilY);
  
  if (distance < 60) { // 충돌 범위
    health--;
    // 충돌 후 악마를 랜덤 위치로 이동 (연속 충돌 방지)
    devilX = random(100, width - 100);
    devilY = random(100, height - 100);
  }
}

void mouseDragged() {
  if (state == 1) {
    // 춘식이를 마우스로 조작
    choonsikX = mouseX;
    choonsikY = mouseY;
  }
}

void mouseClicked() {
  if (state == 0) {
    // 시작 버튼 영역 클릭 확인
    if (mouseX > 300 && mouseX < 500 && mouseY > 250 && mouseY < 350) {
      initGame(); // 게임 초기화
      state = 1;
    }
  } else if (state == 2) {
    // GameOver 상태에서 클릭하면 난이도 증가 후 Ready로
    if (victory && N < maxN) {
      N++; // 쥐 개수 증가
      devilSpeed += 0.2; // 악마 속도 증가
    }
    state = 0; // Ready 상태로
  }
}

void initGame() {
  // 점수 및 체력 초기화
  score = 0;
  health = 3;
  
  // N마리 쥐 랜덤 위치 및 속도 설정
  for (int i = 0; i < N; i++) {
    mouseX_arr[i] = random(100, width - 100);
    mouseY_arr[i] = random(100, height - 100);
    vx[i] = random(-3, 3);
    vy[i] = random(-3, 3);
    // 속도가 너무 느리지 않게
    if (abs(vx[i]) < 1) vx[i] = random(0, 1) > 0.5 ? 2 : -2;
    if (abs(vy[i]) < 1) vy[i] = random(0, 1) > 0.5 ? 2 : -2;
    caught[i] = false;
  }
  
  // 악마 랜덤 위치
  devilX = random(100, width - 100);
  devilY = random(100, height - 100);
  
  // 춘식이 중앙 시작
  choonsikX = width / 2;
  choonsikY = height / 2;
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

void heart(float x, float y, float d) {
  noStroke();
  fill(255, 0, 0);
  triangle(x, y, x+2*d, y, x+d, y+d);
  arc(x+d/2, y, d, d, PI, 2*PI);
  arc(x+d*1.5, y, d, d, PI, 2*PI);
}
