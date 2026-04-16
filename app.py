from fastapi import FastAPI
import joblib
import numpy as np
import os
from pydantic import BaseModel
from typing import List
import pandas as pd

app=FastAPI()
model=joblib.load(os.path.join(os.getcwd(),'model','model.joblib'))

class InputData(BaseModel):
    features:List[float]

@app.get('/')
def home():
    return {"message":'model is running'}


@app.post('/predict')
def predict(data:InputData):
    arr=np.array(data.features).reshape(1,-1)
    preds=model.predict(arr).tolist()
    return {'predictions':preds}