class Webhooks::StripeController < ApplicationController
  # Stripe calls this endpoint directly, not through a browser session.
  skip_before_action :verify_authenticity_token

  def create
    payload = request.body.read
    signature = request.headers["Stripe-Signature"]

    event = Stripe::Webhook.construct_event(
      payload,
      signature,
      ENV.fetch("STRIPE_WEBHOOK_SECRET")
    )

    case event.type
    when "checkout.session.completed"
      session = event.data.object

      if session.payment_status == "paid"
        order = Order.find_by(
          stripe_checkout_session_id: session.id
        )

        if order
          order.update!(
            status: "paid",
            paid_at: Time.current
          )
        end
      end
    end

    head :ok
  rescue JSON::ParserError, Stripe::SignatureVerificationError
    head :bad_request
  end
end
