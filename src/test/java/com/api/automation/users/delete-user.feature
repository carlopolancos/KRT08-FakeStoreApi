@regression @users @delete
Feature: To test DELETE end point of appliation

	Scenario: To delete user
		* def getRandomId = function() { return Math.floor(Math.random() * 10) + 1; }
		* def randomUserId = getRandomId();

		Given url 'https://fakestoreapi.com'
		And path 'users', randomUserId
		When method delete
		Then status 200
		And match response.id == randomUserId
