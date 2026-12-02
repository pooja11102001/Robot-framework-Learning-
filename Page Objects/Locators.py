# Login page
txt_loginUsername = "name:username"
txt_loginPassword = "name:password"
btn_signin = "css:input[value='Log In']"
lnk_logout = "link:Log Out"

# Result elements
lbl_pageTitle = "css:h1.title"
lbl_error = "css:p.error"

# Register page
lnk_register = "link:Register"
txt_firstName = "id:customer.firstName"
txt_lastName = "id:customer.lastName"
txt_street = "id:customer.address.street"
txt_city = "id:customer.address.city"
txt_state = "id:customer.address.state"
txt_zipCode = "id:customer.address.zipCode"
txt_phone = "id:customer.phoneNumber"
txt_ssn = "id:customer.ssn"
txt_regUsername = "id:customer.username"
txt_regPassword = "id:customer.password"
txt_regConfirm = "id:repeatedPassword"
btn_register = "xpath://input[@value='Register']"

# Register result elements
lbl_regWelcome = "css:h1.title"
lbl_regSuccess = "css:#rightPanel p"
lbl_regError = "css:span.error"

# Expected text
exp_regSuccess = "Your account was created successfully. You are now logged in."
exp_pwdMismatch = "Passwords did not match."
exp_userExists = "This username already exists."