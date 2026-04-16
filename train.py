import os
import joblib
from  sklearn.datasets import load_iris
from sklearn.ensemble import RandomForestClassifier
import joblib
import pandas as pd
import numpy as np


# path=r'E:\samples\machine learning'
X=load_iris(as_frame=True)
# X_df=pd.DataFrame(X.data)
X_data=X.data.to_numpy()
y=np.array(X.target)
print(X_data)
print(y)

model=RandomForestClassifier(n_estimators=100)
model.fit(X_data,y)

y_pred=model.predict(X_data)

comp_df=pd.DataFrame({'y_true':y,'y_pred':y_pred})
print(comp_df)
non_matching_df=comp_df[comp_df['y_true']!=comp_df['y_pred']]
print(non_matching_df)

joblib.dump(model,os.path.join('model','model.joblib'))
