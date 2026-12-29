import XCTest
final class JourneyTests:XCTestCase {
 let app=XCUIApplication()
 func shot(_ name:String){let a=XCTAttachment(screenshot:XCUIScreen.main.screenshot());a.name=name;a.lifetime = .keepAlways; add(a)}
 func back(){let b=app.navigationBars.buttons.element(boundBy:0);XCTAssertTrue(b.waitForExistence(timeout:3));b.tap()}
 func testJourney() throws {
 continueAfterFailure=false;app.launchArguments=["-AppleLanguages","(en)","-AppleLocale","en_US"];app.launch()
 if app.buttons["begin"].waitForExistence(timeout:2){app.buttons["begin"].tap()}
 let row=app.buttons["entry-Print studio crate"]
 if !row.exists {
 app.buttons["new"].tap();let name=app.textFields["recordName"];XCTAssertTrue(name.waitForExistence(timeout:3));name.tap();name.typeText("Print studio crate");app.buttons["save"].tap()
 }
 XCTAssertTrue(row.waitForExistence(timeout:5));shot("01-Warehouse");row.tap()
 XCTAssertTrue(app.buttons["tool1"].waitForExistence(timeout:4));shot("02-Crate")
 app.buttons["tool1"].tap();sleep(1);shot("03-Fit");back()
 app.buttons["tool2"].tap();let obj=app.textFields["itemName"];obj.tap();obj.typeText("Linen rolls");app.buttons["addItem"].tap();sleep(1);shot("04-Inventory");back()
 app.buttons["tool3"].tap();sleep(1);if app.buttons["mark"].isHittable {app.buttons["mark"].tap()};shot("05-Label");app.buttons["shareSlip"].tap()
 let sheet=app.sheets.firstMatch;let close=app.buttons["Close"].firstMatch;let copy=app.buttons["Copy"].firstMatch
 _ = sheet.waitForExistence(timeout:2)
 shot("QA-SharePanel")
 let activity = app.descendants(matching:.any).matching(NSPredicate(format:"identifier CONTAINS[c] 'activity' OR identifier CONTAINS[c] 'sharesheet'")).firstMatch
 let localizedCopy=app.descendants(matching:.any).matching(NSPredicate(format:"label IN %@",["Copy","Копировать","Скопировать","Close","Закрыть"])).firstMatch
 print("Share hierarchy: "+app.debugDescription)
 XCTAssertTrue(sheet.exists || close.exists || copy.exists || activity.exists || localizedCopy.exists,"System share sheet should be shown")
 // Terminate to dismiss the system sheet without selecting any recipient or sending data.
 app.terminate();app.launch();XCTAssertTrue(row.waitForExistence(timeout:6));row.tap();back()
 app.terminate();app.launch();XCTAssertTrue(row.waitForExistence(timeout:6));row.tap();app.buttons["edit"].tap();XCTAssertTrue(app.textFields["recordName"].waitForExistence(timeout:3));XCTAssertEqual(app.textFields["recordName"].value as? String,"Print studio crate");app.buttons["Cancel"].tap();back()
 app.buttons["settings"].tap();app.buttons["awards"].tap();XCTAssertTrue(app.staticTexts["Milestones"].firstMatch.waitForExistence(timeout:3));back();app.buttons["Privacy policy"].tap();XCTAssertTrue(app.webViews.firstMatch.waitForExistence(timeout:4))
 }
}