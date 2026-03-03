@regression @users @post
Feature: To create the user entry in the application

	Scenario: To create the user entry
		* def newJsonRequestBody = read('classpath:com/api/automation/resources/user-entry.json')
		Given url 'https://fakestoreapi.com'
		And path 'users'
		And request newJsonRequestBody
		When method post
		Then status 201
		And match response.id == "#number"