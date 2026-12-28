import XCTest
@testable import S1Print

final class PrinterNameTests: XCTestCase {
    func testSupportedNames() {
        for name in ["PPS1_8D2A_BLE", "S1_1234", "LuckP_D1", "Seznik MiniX_513E_LE", "MiniX_513E"] {
            XCTAssertTrue(BluetoothPrinter.isSupportedName(name), name)
        }
    }
    func testUnrelatedDevicesAreHidden() {
        for name in ["", "AirPods Pro", "Mi Band", "JBL Flip"] {
            XCTAssertFalse(BluetoothPrinter.isSupportedName(name), name)
        }
    }
}
