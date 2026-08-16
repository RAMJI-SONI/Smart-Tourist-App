from fastapi import FastAPI
from pydantic import BaseModel
from math import radians,sin,cos,asin,sqrt
import numpy as np
from sklearn.ensemble import IsolationForest
app=FastAPI(title='Tourist Safety AI')
class Point(BaseModel): latitude:float; longitude:float; speed:float=0; inactive_minutes:float=0; deviation_km:float=0; zone_type:str='safe'
def risk_score(p):
    score=0; reasons=[]
    if p.zone_type=='restricted': score+=55; reasons.append('restricted-zone')
    elif p.zone_type=='high-risk': score+=25; reasons.append('high-risk-zone')
    if p.inactive_minutes>=30: score+=25; reasons.append('prolonged-inactivity')
    if p.deviation_km>=1: score+=min(20,p.deviation_km*5); reasons.append('route-deviation')
    if p.speed>=80: score+=15; reasons.append('unusual-speed')
    return min(100,round(score)),reasons
@app.post('/analyze')
def analyze(p:Point):
    score,reasons=risk_score(p); level='critical' if score>=70 else 'high' if score>=45 else 'caution' if score>=20 else 'safe'
    return {'risk_score':score,'risk_level':level,'reasons':reasons,'requires_attention':score>=45}
