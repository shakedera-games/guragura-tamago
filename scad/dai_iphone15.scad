// iPhone 15 用の台。4つの角をおさえてかたむける。受け皿1枚と、丸い底1つ。組んだ時の座標：机 z=0、受け皿の下の面 z=TA。mm
// iPhone の寸法は Apple の公式の寸法図（iphone-15.pdf）から。x=長い向き。カメラは (+x,-y) の角
PART="sara";   // sara=スマホ受け、soko=丸い底、kumi=組んだ形、noseta=スマホをのせた形
TILT=[0,0,0];
PW=147.6; PH=71.63; PT=7.8; PKR=12;   // iPhone の長さ・はば・厚み・角の丸み（だいたい）。ケースつきにする時は、ここを測った値に変える
CAM=[1.22,37.15,3.48];                // カメラの出っぱり：はしから 1.22〜37.15、高さ 3.48
SUKI=.5;                              // iPhone と かべの すき間（片側）
TA=12.8; RM=160;                      // 受け皿の下の高さ（持つ所が机に当たる角度が決まる）、底の丸みの半径
YU=2.6; NOSE=5;                       // うすい床の厚み、iPhone をのせる高さ（カメラが下の面より上にかくれる）
KT=2.8; KH=8.6; KX=24; KY=20;         // 角のかべの厚み・iPhone の下の面からの高さ・長い辺ぞいの長さ（29.9 からボタン）・短い辺ぞいの長さ
MR=13; MD=25;                         // 持つ所の半径、角の丸みのまん中から外へ出す長さ（45度）
HB=9;                                 // 長い辺ぞいの はりのはば（角と まん中を つなぐ）
TOME=8.8; SX=25; SY=48; HQ=21.5; GA=.15;   // 丸い底：これより傾くと円すいの面が机に当たる角度、x・y の半分の長さ、四角い穴の下の半分のはば（45度でせばまる）、すき間
$fn=64;
OX=PW/2+SUKI+KT; OY=PH/2+SUKI+KT; OR=14;
module kakumaru(x,y,r)offset(r)square([2*(x-r),2*(y-r)],center=true);
module soto()kakumaru(OX,OY,OR);
module te(s,t)translate([s*(OX-OR+MD*cos(45)),t*(OY-OR+MD*sin(45))])children();
module mentori(h,c=.5)union(){translate([0,0,c])linear_extrude(h-c)children();linear_extrude(c+.01)offset(delta=-c)children();}
module sara()difference(){union(){
    mentori(YU)soto();
    mentori(NOSE)intersection(){soto();square([68,200],center=true);}                       // まん中は厚く
    for(s=[-1,1],t=[-1,1])mentori(NOSE)hull(){te(s,t)circle(MR);translate([s*(OX-OR),t*(OY-OR)])circle(OR);}          // 角の 持つ所
    for(t=[-1,1])mentori(NOSE)hull()for(s=[-1,1])translate([s*(OX-4),t*(PH/2+1.4+HB/2)])circle(HB/2);       // 角と まん中を つなぐ はり
    for(s=[-1,1])mentori(NOSE)hull()for(t=[-1,1])translate([s*(OX+1),t*(OY-OR)])circle(4);                     // はしの はり
    linear_extrude(NOSE)intersection(){soto();for(k=[0,180])rotate(k){translate([33,4.5])square([50,5]);translate([33,OY-8.5])square([50,20]);}}  // はしの うけ
    linear_extrude(NOSE+KH)intersection(){difference(){soto();kakumaru(PW/2+SUKI,PH/2+SUKI,9);}for(s=[-1,1],t=[-1,1])translate([s*OX,t*OY])square([2*(KX+KT),2*(KY+KT)],center=true);}   // 4すみの かべ
  }
  for(k=[0,180])rotate(k)translate([0,0,-1])linear_extrude(NOSE+1.01)translate([PW/2-CAM[1]-1.2,-PH/2+CAM[0]-1.2])offset(3.5)offset(-3.5)square(CAM[1]-CAM[0]+2.4);   // カメラの窓（どちら向きでも のる）
  for(k=[0,180])rotate(k)translate([0,0,-1])linear_extrude(20)translate([38,12])offset(3)offset(-3)square([26,16]);   // 軽くする穴
  ana(0);translate([0,0,-1])linear_extrude(20)square(2*(HQ-4.5),center=true);
  for(s=[-1,1],t=[-1,1])translate([0,0,NOSE-.8])te(s,t)cylinder(r1=6,r2=8.5,h=1.2);     // 指の くぼみ（深さ0.8）
}
// 四角い すりばちの穴（下が広い）。g だけ小さくすると、はまる方の形
module ana(g=0,h=4.5)hull(){translate([0,0,-.01])linear_extrude(.01)square(2*(HQ-g),center=true);translate([0,0,h])linear_extrude(.01)square(2*(HQ-g-h),center=true);}
// 丸い底：まん中は玉の面、その外は TOME 度の円すい（玉の面に なめらかに つながる）。手前と奥へ のびて、その向きの傾きを止める。立てて刷るので、ころがる面が なめらか
module soko()union(){difference(){translate([-SX,-SY,0])cube([2*SX,2*SY,TA-GA]);
    rotate_extrude()polygon([for(i=[0:24])let(r=RM*sin(TOME)*i/24)[r,RM-sqrt(RM*RM-r*r)],[80,RM-(RM-80*sin(TOME))/cos(TOME)],[80,-1],[0,-1]]);}
  translate([0,0,TA-GA-.01])ana(GA,4.3);}
module iphone(d=0)translate([0,0,TA+NOSE+.01]){linear_extrude(PT)kakumaru(PW/2,PH/2,PKR);rotate(d)translate([0,0,-CAM[2]])linear_extrude(CAM[2]+1)intersection(){kakumaru(PW/2,PH/2,PKR);translate([PW/2-CAM[1],-PH/2+CAM[0]])square(CAM[1]-CAM[0]);}}
module S()translate([0,0,TA])sara();
if(PART=="sara")sara();
if(PART=="soko")rotate(90)translate([0,0,SX])rotate([0,-90,0])soko();
if(PART=="kumi"){color("#e8b04a")S();color("#d2603f")soko();}
if(PART=="noseta"){translate([0,0,RM])rotate(TILT)translate([0,0,-RM]){color("#e8b04a")S();color("#d2603f")soko();color("#30343a")iphone();color("#7fc95c")translate([0,0,TA+NOSE+PT])linear_extrude(.1)kakumaru(PW/2-3.3,PH/2-3.3,8.5);}color("#cfd6da")translate([0,0,-1.02])cube([260,220,2],center=true);}   // 絵のため
