Feature: To create the product entry in the test application

	Scenario: Create product
		* def newProductBody = read('classpath:com/api/automation/resources/product-entry.json')
		* set newProductBody.title = "New Title"
		* set newProductBody.description = "New Description"
		Given url 'https://fakestoreapi.com'
		And path 'products'
		
		And request newProductBody
		When method post
		Then status 201