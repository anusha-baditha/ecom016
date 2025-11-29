import smtplib
from email.message import EmailMessage
def send_mail(to,body,subject):
    server=smtplib.SMTP_SSL('smtp.gmail.com',465)
    server.login('anushakottapalli2005@gmail.com','vlom ualm womu qpty')
    msg=EmailMessage()
    msg['FROM']='anushakottapalli2005@gmail.com'
    msg['TO']=to
    msg['SUBJECT']=subject
    msg.set_content(body)
    server.send_message(msg)
    server.close()
