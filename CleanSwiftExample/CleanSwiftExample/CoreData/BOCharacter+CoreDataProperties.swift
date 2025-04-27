//
//  BOCharacter+CoreDataProperties.swift
//  CleanSwiftExample
//
//  Created by Developer on 27.04.2025.
//
//

import Foundation
import CoreData


extension BOCharacter {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<BOCharacter> {
        return NSFetchRequest<BOCharacter>(entityName: "BOCharacter")
    }

    @NSManaged public var avatarUrl: String?
    @NSManaged public var name: String?
    @NSManaged public var id: Int32

}

extension BOCharacter : Identifiable {

}
