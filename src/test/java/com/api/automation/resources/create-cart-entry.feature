Feature: To create the cart entry in the test application

	Scenario: Create cart
		* def newCartBody = read('classpath:com/api/automation/resources/cart-entry.json')
		* set newCartBody.products[0].title = "New Title"
		* set newCartBody.products[0].description = "New Description"
		Given url 'https://fakestoreapi.com'
		And path 'carts'
		
		And request newCartBody
		When method post
		Then status 201