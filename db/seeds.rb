AdminUser.find_or_create_by!(email: "admin@example.com") do |admin|
	admin.password = "password"
	admin.password_confirmation = "password"
end

Customer.destroy_all

customers = [
	{ full_name: "Arielle Adams", phone_number: "555-111-2222", email_address: "arielle@example.com", notes: "Interested in premium plan." },
	{ full_name: "Brian Brooks", phone_number: "555-111-3333", email_address: nil, notes: "Follow up next quarter." },
	{ full_name: "Chloe Carter", phone_number: "555-111-4444", email_address: "", notes: "Prefers text messages." },
	{ full_name: "Daniel Diaz", phone_number: "555-111-5555", email_address: "daniel@example.com", notes: "Requested a demo." },
	{ full_name: "Evelyn Evans", phone_number: "555-111-6666", email_address: "evelyn@example.com", notes: "Existing customer upgrade." }
]

customers.each do |attributes|
	customer = Customer.create!(attributes)
	image_path = Rails.root.join("public", "icon.png")
	customer.image.attach(
		io: File.open(image_path),
		filename: "icon.png",
		content_type: "image/png"
	)
end