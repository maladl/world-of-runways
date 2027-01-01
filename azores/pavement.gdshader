shader_type spatial;
render_mode cull_disabled;
varying vec2 world;
uniform float runway_half_width = 22.5;
uniform float runway_end = 320.0;
void vertex() {
    world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz;
}

float hash(vec2 p) {
    vec3 a = fract(vec3(p.xyx) * vec3(.1031,.1030,.0973));
    a += dot(a,a.yzx+33.33);
    return fract((a.x+a.y)*a.z);
}
float noise(vec2 p) {
    vec2 i=floor(p), f=fract(p);
    f=f*f*(3.0-2.0*f);
    return mix(mix(hash(i),hash(i+vec2(1,0)),f.x),
               mix(hash(i+vec2(0,1)),hash(i+1.0),f.x),f.y);
}
float box(vec2 p,vec2 b){
    vec2 d=abs(p)-b;
    return length(max(d,vec2(0)))+min(max(d.x,d.y),0.0);
}
float paint(float d) {return 1.0-smoothstep(-.14,.14,d);}
float line(float d, float width) {return paint(abs(d)-width);}
float segment(vec2 p,vec2 a,vec2 b){
    vec2 v=b-a;
    return length(p-a-clamp(dot(p-a,v)/dot(v,v),0.0,1.0)*v);
}
// Stencilled runway end numbers. Local +x is right when facing down the strip.
float loop_shape(vec2 p, float h) {
    vec2 q = abs(p)-vec2(3.3,h);
    return abs(max(max(q.x,q.y),(q.x+q.y+1.15)*.7071))-.98;
}
float designator(vec2 uv, bool eastbound) {
    vec2 a = uv + vec2(5.7,0.0);
    vec2 b = uv - vec2(5.7,0.0);
    if(eastbound) {
        float nine = loop_shape(b+vec2(0.0,3.8),3.8);
        nine = min(nine,segment(b,vec2(3.3,-2.0),vec2(3.3,6.2))-.98);
        nine = min(nine,segment(b,vec2(3.3,6.2),vec2(1.9,7.6))-.98);
        nine = min(nine,box(b-vec2(-.35,7.6),vec2(2.45,.98)));
        return min(loop_shape(a,7.6),nine);
    }
    float two = box(a-vec2(0,7.6),vec2(4.25,.98));
    two = min(two,segment(a,vec2(-3.3,7.6),vec2(-3.3,4.6))-.98);
    two = min(two,segment(a,vec2(-3.3,4.6),vec2(3.3,-2.8))-.98);
    two = min(two,segment(a,vec2(3.3,-2.8),vec2(3.3,-7.6))-.98);
    two = min(two,box(a-vec2(0,-7.6),vec2(3.3,.98)));
    two = min(two,box(a-vec2(-3.3,-6.2),vec2(.98,2.38)));
    float seven = min(box(b-vec2(0,-7.6),vec2(4.25,.98)),
                      segment(b,vec2(3.3,-7.6),vec2(-2.2,7.6))-.98);
    return min(two,seven);
}
float bend(vec2 p, vec2 quadrant) {
    vec2 v=p*quadrant;
    if (min(v.x,v.y)<0.0) return 999.0;
    return abs(length(p)-32.0);
}
void fragment() {
    vec2 p=world, a=p-vec2(-112,78);
    float grain=hash(floor(p*9.0))-.5;
    float mottling=noise(p*.028)*.55+noise(p*.13)*.3+noise(p*.7)*.15;
    float mown=smoothstep(.1,.9,noise(p*.013+33.0));
    vec3 col=mix(vec3(.31,.40,.235),vec3(.57,.59,.345),mottling*.7+mown*.3);
    col+=.016*sin(p.y*1.15)+grain*.035;
    float rw=abs(p.y+104.0);
    float along=abs(p.x);
    float runway=box(vec2(p.x,p.y+104.0),vec2(runway_end,runway_half_width));
    float from_end=runway_end-along;
    float taxi=segment(p,vec2(-112,86.22),vec2(-112,32));
    taxi=min(taxi,bend(p-vec2(-80,32),vec2(-1,-1)));
    taxi=min(taxi,bend(p-vec2(-144,32),vec2(1,-1)));
    vec2 side=vec2(along,p.y);
    taxi=min(taxi,segment(p,vec2(-248,0),vec2(248,0)));
    taxi=min(taxi,bend(side-vec2(248,-32),vec2(1,1)));
    taxi=min(taxi,segment(side,vec2(280,-32),vec2(280,-72)));
    taxi=min(taxi,bend(side-vec2(248,-72),vec2(1,-1)));
    float apron=box(a-vec2(0,-19),vec2(46,49))-4.0;
    float field=min(min(runway,taxi-15.0),apron);
    col=mix(col,vec3(.48,.50,.30)+grain*.06,paint(field-3.0*mottling));
    vec3 asphalt=vec3(.258,.275,.285)+grain*.050+(mottling-.5)*.075;
    col=mix(col,asphalt*.82,paint(field-1.2));
    col=mix(col,asphalt*1.22,paint(taxi-15.0));
    vec2 slab=mod(a+3.0,6.0)-3.0;
    float joint=max(abs(slab.x),abs(slab.y));
    vec3 concrete=vec3(.59,.58,.54)+(hash(floor((a+3.0)/6.0))-.5)*.049;
    concrete+=grain*.045+(mottling-.5)*.06;
    concrete-=.090*line(joint-3.0,.065);
    col=mix(col,concrete,paint(apron));
    vec3 yellow=vec3(.99,.73,.13);
    vec3 white=vec3(.94,.93,.86);
    float edge=line(taxi-13.5,.20)+line(taxi-12.8,.17);
    if(apron>0.0) col=mix(col,yellow,clamp(edge,0.0,1.0)*.86);
    if (a.y>-31.0) {
        float safe=box(a,vec2(18.5,17));
        if(a.y>0.0 || abs(a.x)>14.0) {
            col=mix(col,white,line(safe,.51));
            col=mix(col,vec3(.78,.22,.14),line(safe,.28));
        }
        if(abs(a.x)<18.0) col=mix(col,white,line(a.y-22.0,.19));
        if(abs(a.x)>25.0 && abs(a.x)<32.0 && abs(a.y)<20.0)
            col=mix(col,white,line(mod(a.x+a.y,2.4)-1.2,.15)*.7);
    }
    col=mix(col,asphalt,paint(runway));
    if (runway<0.0) {
        col-=.04*exp(-.15*pow(rw-2.0,2.0));
        if(along<246.0 && mod(p.x+8.0,24.0)<16.0) col=mix(col,white,line(rw,.47));
        if(from_end>5.0 && from_end<21.0 && rw>2.0 && rw<20.0)
            col=mix(col,white,line(mod(rw-2.0,3.0)-1.5,.91));
        if(along>161.0 && along<182.0) col=mix(col,white,line(rw-9.0,2.4));
        if(taxi>15.0) col=mix(col,white,line(rw-(runway_half_width-1.0),.29));
        col=mix(col,white,line(from_end-3.0,.55));
    }
    col=mix(col,vec3(.16,.16,.135),line(taxi,.46)*.8);
    col=mix(col,yellow,line(taxi,.26));
    if (abs(along-280.0)<13.0 && abs(p.y+54.0)<2.5) {
        col=mix(col,asphalt*.72,.9);
        if(p.y>-54.0 || mod(p.x,3.0)<1.7)
            col=mix(col,yellow,line(mod(p.y+54.0,1.2)-.6,.29));
    }
    if(abs(a.x)<3.4) col=mix(col,yellow,line(a.y-8.22,.23));
    if(abs(from_end-36.0)<10.0 && rw<11.0) {
        vec2 uv = vec2(-sign(p.x)*(p.y+104.0),36.0-from_end);
        col=mix(col,white,paint(designator(uv,p.x<0.0)));
    }
    ALBEDO=OUTPUT_IS_SRGB ? col : pow(max(col,vec3(0.0)),vec3(2.2));
    ROUGHNESS=.92;
    SPECULAR=.14;
}
