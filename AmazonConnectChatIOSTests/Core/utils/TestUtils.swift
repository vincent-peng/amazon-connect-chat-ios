// Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
// SPDX-License-Identifier: Apache-2.0

@testable import AmazonConnectChatIOS

struct TestUtils {
    static func writeSampleTextToUrl(url: URL) {
        let fileContents = "Sample text file contents"
        do {
            try fileContents.write(to: url, atomically: true, encoding: .utf8)
            SDKLogger.logger.logDebug("File created successfully at: \(url.path)")
        } catch {
            SDKLogger.logger.logError("Failed to create file: \(error.localizedDescription)")
            return
        }
    }
}

struct TestConstants {
    static let sampleAttachmentHeaders = [
        "x-amz-meta-contact_id": "12345",
        "x-amz-meta-initial_contact_id": "12345",
        "x-amz-expected-bucket-owner": "24680",
        "x-amz-acl": "bucket-owner-full-control",
        "x-amz-server-side-encryption-context": "123e4567-e89b-12d3-a456-426614174000",
        "Content-Disposition": "attachment; filename=\"sample.txt\"",
        "x-amz-meta-account_id": "12345",
        "x-amz-server-side-encryption-aws-kms-key-id": "arn:aws:kms:us-east-1:123456789012:key/sample",
        "Content-Length": "12345",
        "x-amz-security-token": "test-session-token",
        "x-amz-server-side-encryption": "aws:kms",
        "Content-Type": "text/plain",
        "x-amz-meta-organization_id": "12345"
    ]
    
    static let sampleAttachmentHttpHeaders: HttpHeaders = [
        HttpHeaders.Key.amzMetaContactId: "12345",
        HttpHeaders.Key.amzMetaInitialContactId: "12345",
        HttpHeaders.Key.amzExpctedBucketOwner: "24680",
        HttpHeaders.Key.amzAcl: "bucket-owner-full-control",
        HttpHeaders.Key.amzServerSideEncryptionContext: "123e4567-e89b-12d3-a456-426614174000",
        HttpHeaders.Key.contentDisposition: "attachment; filename=\"sample.txt\"",
        HttpHeaders.Key.amzMetaAccountId: "12345",
        HttpHeaders.Key.amzServerSideEncryptionAwsKmsKeyId: "arn:aws:kms:us-east-1:123456789012:key/sample",
        HttpHeaders.Key.contentLength: "12345",
        HttpHeaders.Key.amzSecurityToken: "test-session-token",
        HttpHeaders.Key.amzServerSideEncryption: "aws:kms",
        HttpHeaders.Key.contentType: "text/plain",
        HttpHeaders.Key.amzMetaOrganizationId: "12345"
    ]
    
    static let testFileUrl = FileManager.default.temporaryDirectory.appendingPathComponent("sample.txt")
}
