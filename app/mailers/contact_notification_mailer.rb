class ContactNotificationMailer < ApplicationMailer
  def send_email(contact)
    @contact = contact
    @body = @contact.message
    mail(to: ENV.fetch('PROF_EMAIL'), subject: "Contact Form Submission", from: "no.reply@kpasqualoni.com")
  end
end
