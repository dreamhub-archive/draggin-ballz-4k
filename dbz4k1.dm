#define D #define
D AM atom/movable
D M src
D V var
D H(x)while(x)
D R return
D I(x)istype(x)
D B break
D Z null
D A(x)spawn(x)
D X world
D Y density
D WT world.time
D T loc
D W(x)locate(x)
D F(x,y)for(x in y)
D P F(i,X)
D Q(x)if(x)
D J else
D MS screen
D S client.MS
D CL Click()
D C client
D N(x)prob(x)
D PK(x)pick(x)
D QT Q((U&&U:u!=M)||!U)
D QW Q(m&&N(35))
D E(x)Move(x)
D GS(x)E(get_step_to(M,x))
D AL(x,y)F(var/y/b,X)x+=b
D O(x)range(x)
D OS(x)O(7)<<Sn[x]
D G dir
D MC(x)Q(I(a)&&a:C)a:S x=Et
V K[],Fl[0],Ca[0],Sa[0],Bz[0],d,e,obj/b/f,obj/c/g,AM{h},mob/i,ig
V{obj{Db;Hd;Hp;L;Tb;Et}Sn}
X
	view=6;New(){AL(Fl,turf/f);AL(Ca,turf/f/b);AL(Sa,turf/s);Db=W("D");K=Db.s;Hd=W("H");Hp=W("?");L=W("E");Tb=W("T");Et=W("F");Sn=Hp.s;name=K[1];hub=K[7];s()}
proc/s(){F(f,X)f.e();F(g,X)g.e();P{i.o=i.st;i.h()}ig=1}
atom/var/s[0]
AM
	V{j=0;k=1;l=0;m=0;n=0;o=0;q=0;dg=1;p=0;tp=0;AM{r;t;u}lk=0}New(){u=M;..()}E(a){Q(r)R 0;V/b=T;.=..();Q(T!=b){.=1;h=t;s.len=0;H(h){Q(h in s)B;s+=h;d=h.T;Q(b!=d){h.T=b;h.G=get_dir(d,b);b=d;h=h.t}J{h=Z}}}}proc{a(a){a:b();a:t=t;Q(t)t.r=a;a:r=M;a:u=u;t=a;m+=a:p;O(6)<<Sn[pick(2,3)];R 1}b(a){Q(a){Q(a:u!=M)R;Q(a:r)a:r.t=Z;Q(a:t)OS(4);a:d();c()}J Q(u)u.b(M)}c(){h=M;m=0;H(h){Q(h.t==M){h.t=Z;B}h.u=u;h=h.t}h=t;H(h){m+=h.p;h=h.t}}d(){h=M;H(h){h.u=h;h.r=Z;d=h.t;h.t=Z;h=d}}e(){do{d=PK(Fl)}H(d:contents:len);T=d}f(a){V/b=G;Q(a)j=a;Q(j==L.s[G]){l=0;R}Q(a){Q(!l){Q(step(M,j)){l=k;A(l+1)f(0)}J G=b}}J{Q(!step(M,j)){G=b;Q(l){Q(!step(M,b))l=0;J{A(l)f(0)}}}J{Q(k){l=k;A(l)f(0)}}}}}
area/e{Entered(mob/a)MC(+);Exited(mob/a)MC(-)}
turf
	Enter(a){e=get_dir(a,M);if (e&&!(e in Tb.s)){A(-1){d=Et.s[e];s=d:Copy();do{d=PK(s);s-=d}while(!a:E(get_step(a,d))&&s.len)}R 0}d=Z;F(d,M){Q(!d:lk&&(a:m+d:p)<=(9*(a:n+5))&&d:q<=a:n&&d:dg){d:T=a:T;a:a(d)}}Q(d)R 1;R..()}k;s;f{b;c}d/Enter(a){Q(get_dir(M,a)&5)R 0;R..()}r{V/q=0;Enter(mob/a){Q(I(a))F(i,M)R 0;.=..();Q(I(a)&&a==a.u){e=0;F(d,M)e+=d:Y;R(!a.v&&!e)}}Entered(mob/a){Q(I(a)&&ig)A(0){a.lk=1;V/c=a.t;a.t=Z;V/b=0;H(c){OS(5);b++;sleep(4);V/nc=c:t;c:r=Z;c:Y=0;c:E(M);c:Y=1;Q(ismob(c:u))c:u:w+=c:p*b*(c:tp==q?10:1);c:T=Z;c:t=Z;c:u=c;Q(c:tp!=q)c:e();J Bz-=c;c=nc}a.b();a.lk=0;Q(!Bz.len){ig=0;X<<K[9];V/qp[0];P Q(i.C&&i.T){qp[i.key]=i.w;X<<"[i]\t[i.w]"}Q(world.Export("[K[3]][list2params(qp)]"))X<<K[10];X<<K[11];A(600)s()}}}}c/Enter(mob/a)Q(I(a)&&a.v)R ..()
obj
	d/CL usr.b();e/CL usr.i();t/CL usr.l();h/CL usr.q(13,8);b/e(){Bz-=M;Bz+=M;..()};c{V/w;e(){V/b=Fl;Fl=Ca;..();Fl=b}}f/CL usr.n()
mob
	V{mt=0;ec;obj/c/v;ap;w=0;st=1}Y=1;o=1;p=50;icon='g.dmi';k=2;Login(){M<<sound(Sn[1],1);Q(icon_state)T=PK(Sa);J{F(d,Hd.s)M<<browse_rsc(d);q(12)}}Logout(){k();T=Z;R..()}a()Q(..()&&C){S+=Db;S+=Tb}c(){..();Q(C&&!m){S-=Db;S-=Tb}}e(){Q(C)h();J..()}Bump(a){g=a;Q(I(g)&&!v&&!g.w){a:Y=0;E(a:T);a:Y=1;Q(C)S+=L}J R..()}E(a){Q(lk||WT<mt)R 0;.=..();d=0;F(g,T){Q(!v&&!g.w)d=1;B}Q(!d&&!v&&C)S-=L;mt=WT+round(1.5*m/(5+n));Q(!.&&(u!=M)){d=u.n-q;e=0;Q(d>0)e=50/d;J Q(d<0)e=99+(12/d);J e=75;Q(N(e))b()}}Stat(){statpanel(K[2]);P Q(i.C)stat("[i]","$[i.w] / [i.o]");stat(K[4],Bz.len)}f{V{U;sp;rc}w{e();p(){F(i,O(2)){G=get_dir(M,i);R}o()}}New(){.=..();m()}proc{m()A(sp){p();m()}o()Q(N(20)||!E(get_step(M,G)))G=PK(Tb.s);p(){d=Z;QT{Q(!(U in O(6))||N(5)){U=Z;F(i,O(6)){Q(i.C&&i.u!=M&&!i.v&&N(80))d=i}Q(d)U=d}}Q(U&&U:u!=M&&N(96)){QW l();Q(m)b();Q(get_dist(M,U)<=1){E(U:T)}J{GS(U)}}J{d=Z;QT{QW{l()}}Q(rc in O(30)){d=rc}J{F(var/turf/r/b,O(30))d=b}Q(d&&U){rc=d;GS(d)}J o()}}}}verb/say(a as text){set hidden=1;X<<html_encode("<[M]> [a]")}proc{g(){Q(v)switch(G){Q(1)f(2);Q(2)f(1);Q(4)f(8);Q(8)f(4)}}h(c){Q(c)icon_state=c;w=0;n=o;q=o;ec=1;Q(C)T=PK(Sa);J e()}i(){Q(v)k();J j()}j(){g=Z;F(g,T)B;Q(I(g)&&!v&&!g.w){v=g;g.w=M;ap=icon;b();T=g.T;G=g.G;icon=g.icon;g.T=Z;n+=v.n;q+=v.q;l=0;S+=L}}k(){Q(v){g();b();v.w=Z;v.T=T;v.G=G;icon=ap;n=o;q=o;v=Z}}l(){Q(t){V/b=t;b:k=max(b:p/2/o,1);b();b:T=T;b:G=G;b:n=o;b:f(G)}}n(){V/b=ec*50;Q(w>=b){ec++;n=++o;q=o;w-=b}}q(a,b=6)M<<browse(K[a],K[b])}
C
	command_text="say ";preload_rsc=1;V/m;New(){.=..();m=mob;MS+=Hd;MS+=Hp}East(){Q(m:v)m:f(4);J R..()}West(){Q(m:v)m:f(8);J R..()}South(){Q(m:v)m:f(2);J R..()}North(){Q(m:v)m:f(1);J R..()}Topic(h){m:q(5);m:o=m:st;m:h(h)}