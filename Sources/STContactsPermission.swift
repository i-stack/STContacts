//
//  STContactsPermission.swift
//  STContacts
//

import Contacts
import STBaseProject

/// 通讯录权限适配器，复用 `STContactService` 的授权实现。
@MainActor
public final class STContactsPermission: STPermission {

    public init() {}

    public var kind: STPermissionKind { .contacts }

    public var requiredInfoPlistKeys: [String] { ["NSContactsUsageDescription"] }

    public func status() async -> STPermissionStatus {
        Self.map(STContactService.shared.permissionStatus)
    }

    public func request() async -> STPermissionStatus {
        try? await STContactService.shared.requestPermission()
        return await status()
    }

    public nonisolated static func map(_ status: STContactPermissionStatus) -> STPermissionStatus {
        switch status {
        case .notDetermined: return .notDetermined
        case .authorized:    return .authorized
        case .limited:       return .limited
        case .denied:        return .denied
        case .restricted:    return .restricted
        }
    }
}
