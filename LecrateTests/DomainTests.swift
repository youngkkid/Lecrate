import XCTest
@testable import Lecrate
final class DomainTests:XCTestCase {
 func testReferenceCalculation(){let p=CrateCalc(Record(name:"Shelf",numbers:[40,30,20]));XCTAssertEqual(p.liters,24);XCTAssertEqual(p.fit([10,10,10]).0,24);XCTAssertEqual(p.fit([50,4,4]).0,0);XCTAssertEqual(p.fit([20,40,30]).0,1);XCTAssertEqual(p.fit([0,2,3]).0,0);let q=CrateCalc(Record(name:"Narrow",numbers:[39.99,30,20]));XCTAssertEqual(q.fit([40,30,20]).0,0)}
 @MainActor func testRoundTripEditDelete() throws {
 let url=URL.temporaryDirectory.appending(path:UUID().uuidString).appending(path:"store.json")
 let store=Studio(file:url);var record=Record(name:"First",numbers:recordFields.map{$0.initial});XCTAssertTrue(store.save(record));record.name="Second";XCTAssertTrue(store.save(record));store.mark(record.id)
 let read=Studio(file:url);XCTAssertEqual(read.ledger.entries.count,1);XCTAssertEqual(read.ledger.created,1);XCTAssertEqual(read.entry(record.id)?.name,"Second");XCTAssertEqual(read.entry(record.id)?.count,1);read.delete(record.id);XCTAssertTrue(Studio(file:url).ledger.entries.isEmpty);XCTAssertEqual(read.ledger.marked,1)
 }
 @MainActor func testCorruptStorePreserved() throws {let url=URL.temporaryDirectory.appending(path:UUID().uuidString);let corrupt=Data("broken".utf8);try corrupt.write(to:url);let store=Studio(file:url);XCTAssertNotNil(store.warning);XCTAssertFalse(store.save(Record(name:"x",numbers:[])));XCTAssertEqual(try Data(contentsOf:url),corrupt)}
}