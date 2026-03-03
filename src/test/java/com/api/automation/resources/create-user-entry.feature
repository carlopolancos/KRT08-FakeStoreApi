Feature: To create the user entry in the test application

	Scenario: Create user
		* def newUserBody = read('classpath:com/api/automation/resources/cart-entry.json')
		* set newUserBody.username = "Carlo"
		* set newUserBody.email = "Polancos"
		* set newUserBody.password = "Master"
		Given url 'https://fakestoreapi.com'
		And path 'users'

		And request newUserBody
		When method post
		Then status 201