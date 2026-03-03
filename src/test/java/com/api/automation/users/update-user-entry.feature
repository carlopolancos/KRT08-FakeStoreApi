@regressions @users @put
Feature: To test the updation of user entry in the test application

	Background: Create and initialize base URL
		Given url 'https://fakestoreapi.com'
		* def newUserBody = read('classpath:com/api/automation/resources/user-entry.json')
		* def getRandomId = function() { return Math.floor(Math.random() * 10) + 1; }
		* def randomUserId = getRandomId()
		* set newUserBody.id = randomUserId

	Scenario: To update the user entry
		#Create a new user entry
		Given path 'users'

		And request newUserBody
		When method post
		Then status 201
		
		#Update entry
		Given path 'users', randomUserId
		* set newUserBody.username = 'Shiso'
		* set newUserBody.email = 'Sagun'
		* set newUserBody.password = 'Bangus'
		And request newUserBody
		When method put
		Then status 200
		And match response == newUserBody

	Scenario: To update the user entry by calling another feature file
		#Create a new user entry
		* call read('classpath:com/api/automation/resources/create-user-entry.feature')
		
		#Update entry
		Given path 'users', randomUserId
		* set newUserBody.username = 'Shiso'
		* set newUserBody.email = 'Sagun'
		* set newUserBody.password = 'Bangus'
		And request newUserBody
		When method put
		Then status 200
		And match response == newUserBody