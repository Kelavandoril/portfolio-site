class ContactController < ApplicationController
  allow_unauthenticated_access
  def new
    @contact = Contact.new
  end

  def create
    @contact = Contact.new(contact_params)
    if @contact.valid?
      ContactNotificationMailer.send_email(@contact.attributes).deliver_later
      redirect_to new_contact_path, notice: "Message sent!"
    else
      render :new
    end
  end

  private
    def contact_params
      params.require(:contact).permit(:name, :email, :message)
    end
end
