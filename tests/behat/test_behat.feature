@block @block_modlib

Feature: Adding and configuring Content Creation blocks
  In order to have a Content Creation block on a page
  As admin
  I need to be able to insert and configure a Content Creation block

  Background:
    Given the following "users" exist:
      | username | firstname | lastname | email                |
      | teacher1 | Teacher   | 1        | teacher1@example.com |
      | student1 | Student   | One      | student1@example.com |
    And the following "categories" exist:
      | name      | idnumber  |
      | Templates | templates |
    And the following "courses" exist:
      | fullname          | category  | shortname | idnumber | format | coursedisplay | numsections |
      | Course 1          |           | C1        | C1       | topics | 0             | 5           |
      | Template Course 1 | templates | TC1       | TC1      | topics | 0             | 3           |
    And the following "activities" exist:
      | activity | name              | intro                       | course | idnumber | section |
      | assign   | Test assignment 1 | Test assignment description | TC1    | assign1  | 1       |
      | book     | Test book 1       | Test book description       | TC1    | book1    | 2       |
      | choice   | Test choice 1     | Test choice description     | TC1    | choice1  | 4       |
    And the following "course enrolments" exist:
      | user     | course | role           |
      | teacher1 | C1     | editingteacher |
      | teacher1 | TC1    | editingteacher |
      | student1 | C1     | student        |
    When I log in as "admin"
    And I navigate to "Plugins > Blocks > Module Library" in site administration
    And I set the field "Course category for module templates" to "Templates"
    And I press "Save changes"
    And I log out


  @javascript
  Scenario: When installed the Content Creation (modlib) it can be seen
    When I log in as "teacher1"
    And I am on "Course 1" course homepage with editing mode on
    And I add the "Module Library" block
    Then I should see "Module Library"
    And I should see "No Template selected! Please click on the cogwheel to configure the block."

    When I configure the "Module Library" block
    And I set the field "Template Course" to "Template Course 1"
    And I press "Save changes"

    Then I should not see "Test book 1" in the "#section-1" "css_element"
    And I should not see "Test choice 1" in the "#section-1" "css_element"

    And I click on "Book: Test book 1" "text" in the ".block_modlib" "css_element"
    And I click on "Choice: Test choice 1" "text" in the ".block_modlib" "css_element"

    And I press "Select a topic/section where selected template(s) will be installed"
    And I click on "Topic 1" "text" in the ".dropdown-menu.modlib-sections" "css_element"

    Then I should see "Test book 1" in the "#section-1" "css_element"
    And I should see "Test choice 1" in the "#section-1" "css_element"
