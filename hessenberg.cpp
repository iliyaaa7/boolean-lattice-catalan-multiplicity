// Characteristic polynomial of a centrosymmetric Pascal block, modulo p.
// Binary64 only stores exact small integers here. See certificate notes.
#include <vector>
#include <cmath>
#include <algorithm>
using namespace std;
using V=vector<double>;
static int inv(int a,int p){
    int b=p-2,r=1;
    while(b){if(b&1)r=1LL*r*a%p;a=1LL*a*a%p;b>>=1;}
    return r;
}
extern "C" void compute(int d,int sign,int p,int *out){
    const int q=(d+1)/2, n=q+(!(d&1)&&sign==1);
    const double P=p, r=1./p;
    auto mod=[=](double a){return a-P*floor((a+0.5)*r);};
    vector<V> bin(d+1,V(d+1));
    for(int i=0;i<=d;i++){
        bin[i][0]=1;
        for(int j=1;j<=i;j++){
            double t=bin[i-1][j]+bin[i-1][j-1];
            bin[i][j]=t>=P?t-P:t;
        }
    }
    auto entry=[&](int i,int j){return bin[j][i]+bin[d-j][d-i];};
    vector<V> a(n,V(n));
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)
        a[i][j]=mod(entry(i,j)+(j<q?sign*entry(i,d-j):0)+2*P);
    for(int k=1;k<n;k++){
        int u=k;
        while(u<n && fmod(a[u][k-1],P)==0)++u;
        if(u==n)continue;
        if(u!=k){swap(a[u],a[k]);for(auto& v:a)swap(v[u],v[k]);}
        int b=inv(int(a[k][k-1]),p);
        V f(n);
        for(int i=k+1;i<n;i++){
            f[i]=mod(b*a[i][k-1]);
            double m=P-f[i];auto l=a[i].data(),h=a[k].data();
            for(int j=k;j<n;j++)l[j]=mod(l[j]+m*h[j]);
        }
        for(int i=0;i<n;i++){
            double sum=a[i][k];auto l=a[i].data();
            for(int j=k+1;j<n;j++)sum+=f[j]*l[j];
            a[i][k]=mod(sum);
        }
    }
    vector<V> c(n+1,V(n+1));
    c[0][0]=1;
    for(int i=0;i<n;i++){
        auto l=c[i+1].data();
        for(int j=0;j<=i;j++)l[j+1]=c[i][j];
        double v=1;
        for(int k=i;k>=0;k--){
            double m=P-mod(v*a[k][i]);auto t=c[k].data();
            for(int j=0;j<=k;j++)l[j]+=m*t[j];
            if(k)v=mod(v*a[k][k-1]);
        }
        for(int j=0;j<=i;j++)l[j]=mod(l[j]);
    }
    for(int i=0;i<=n;i++)out[i]=int(c[n][i])%p;
}
