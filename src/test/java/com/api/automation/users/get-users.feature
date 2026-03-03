@regression @users @get
Feature: To test the GET end point of the application

    Background: Setup the Base path
        Given url 'https://fakestoreapi.com'
        * def expectedJsonResponse = read('classpath:com/api/automation/resources/user-response.json')

    Scenario: To get all the data
        Given path 'users'
        When method get
        Then status 200
        And match each response == expectedJsonResponse

    Scenario: To get a single user
        * def getRandomId = function() { return Math.floor(Math.random() * 10) + 1; }
        * def randomUserId = getRandomId();
        Given path 'users/', randomUserId
        When method get
        Then status 200
        And match response == expectedJsonResponse
        And match response.id == randomUserId