from itsdangerous import URLSafeTimedSerializer
salt='otpverify'
secret_key='code@888'
def endata(data):
    serializer=URLSafeTimedSerializer(secret_key)
    return serializer.dumps(data,salt=salt)
def dndata(data):
    serializer=URLSafeTimedSerializer(secret_key)
    return serializer.loads (data,salt=salt)