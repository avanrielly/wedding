require "csv"

class InvitesController < ApplicationController
  # The guest list and the CSV import are for the couple only. Guests look up and edit their own invite.
  # The bang readers raise when a setting is missing or blank, so the app fails to boot rather than accepting an empty
  # username and password.
  http_basic_authenticate_with name: Rails.application.credentials.admin!.username!,
                               password: Rails.application.credentials.admin!.password!,
                               only: %i[import batch results]

  def index
    return if params[:email].blank?

    invite = Invite.joins(:guests).find_by(guests: { email: params[:email].strip.downcase })
    if invite
      redirect_to edit_invite_path(invite)
    else
      flash.now.alert = "#{params[:email]} is not registered to an invite.  Please try another one or contact us."
    end
  end

  def edit
    @invite = Invite.find(params[:id])
  end

  def update
    @invite = Invite.find(params[:id])
    if invite_params[:coming].to_i > @invite.invites
      flash.alert = "There is limited space for the reception and you are limited to #{@invite.invites} invites."
      return redirect_to edit_invite_path(@invite)
    end

    if @invite.update(invite_params)
      flash.notice = "You have successfully RSVP'd."
      redirect_to root_path
    else
      flash.alert = "There was an error saving your RSVP.  Please contact us."
      redirect_to edit_invite_path(@invite)
    end
  end

  def import; end

  def batch
    unless params[:csv].respond_to?(:path)
      flash.alert = "Choose a CSV file to import."
      return redirect_to import_invites_path
    end

    count = 0
    Invite.transaction do
      CSV.foreach(params[:csv].path, headers: true) do |row|
        guests = [ Guest.new(email: row["email"]&.strip&.downcase, name: row["name"]) ]
        if row["spouse_email"].present?
          guests << Guest.new(email: row["spouse_email"].strip.downcase, name: row["spouse_name"])
        end
        Invite.create!(invites: row["invites"], guests: guests)
        count += 1
      end
    end
    flash.notice = "Imported #{count} invites."
    redirect_to results_invites_path
  rescue CSV::MalformedCSVError, ActiveRecord::ActiveRecordError => e
    flash.alert = "Nothing was imported: #{e.message}"
    redirect_to import_invites_path
  end

  def results
    @coming = Invite.includes(:guests).where(confirmed: true)
    @declined = Invite.includes(:guests).where(confirmed: false)
    @undecided = Invite.includes(:guests).where(confirmed: nil)
  end

  private

  def invite_params
    params.require(:invite).permit(:confirmed, :comments, :people, :coming)
  end
end
