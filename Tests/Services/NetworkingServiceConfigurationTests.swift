/*
 * Copyright (c) 2023 European Commission
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import Testing
import Foundation

@testable import StatiumSwift

// MARK: - NetworkingService Configuration Tests

@Suite
struct NetworkingServiceConfigurationTests {

  @Test
  func testInit_WhenConfigurationGiven_ThenSessionUsesItsTimeouts() async {
    let configuration = URLSessionConfiguration.ephemeral
    configuration.timeoutIntervalForRequest = 15
    configuration.timeoutIntervalForResource = 120

    let session = await NetworkingService(configuration: configuration).session

    #expect(session.configuration.timeoutIntervalForRequest == 15)
    #expect(session.configuration.timeoutIntervalForResource == 120)
  }

  @Test
  func testInit_WhenConfigurationAllowsCookies_ThenCookiesStayOff() async {
    let configuration = URLSessionConfiguration.default
    configuration.httpCookieAcceptPolicy = .always
    configuration.httpShouldSetCookies = true

    let session = await NetworkingService(configuration: configuration).session

    #expect(session.configuration.httpCookieAcceptPolicy == .never)
    #expect(session.configuration.httpShouldSetCookies == false)
    #expect(configuration.httpCookieAcceptPolicy == .always)
    #expect(configuration.httpShouldSetCookies == true)
  }

  @Test
  func testInit_WhenConfigurationGiven_ThenSSRFChecksStayOn() async {
    let service = NetworkingService(configuration: .default)

    #expect(await service.session.delegate is SSRFRedirectDelegate)
    let result = await service.get(url: URL(string: "http://example.com/status")!, headers: [:])
    #expect(result == .failure(.invalidURLScheme))
  }
}
