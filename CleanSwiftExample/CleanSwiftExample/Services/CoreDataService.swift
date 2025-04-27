//
//  CoreDataService.swift
//  CleanSwiftExample
//
//  Created by Developer on 27.04.2025.
//

import UIKit
import CoreData

protocol ICoreDataService {
    func saveCharacter(character: CharacterResponse)
    func updateCharacter(character: CharacterResponse)
    func getCharacters() -> [BOCharacter]
    func getCharacterById(_ id: Int) -> BOCharacter?
}

final class CoreDataService: ICoreDataService {
    
    // MARK: - ICoreDataService
    
    func saveCharacter(character: CharacterResponse) {
        guard let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext else {
            return
        }
        
        let fetchRequest: NSFetchRequest<BOCharacter> = BOCharacter.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", character.id)
        
        do {
            let existingRecords = try context.fetch(fetchRequest)
            
            if existingRecords.isEmpty {
                let savedCharacter = BOCharacter(context: context)
                savedCharacter.name = character.name
                savedCharacter.avatarUrl = character.image
                savedCharacter.id = Int32(character.id)
                
                try context.save()
            } else {
                updateCharacter(character: character)
            }
            
        } catch {
            print("Core Data operation failed: \(error.localizedDescription)")
        }
    }
    
    func updateCharacter(character: CharacterResponse) {
        guard let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext else {
            return
        }
        
        let fetchRequest: NSFetchRequest<BOCharacter> = BOCharacter.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", character.id)
        
        do {
            if let savedCharacter = try context.fetch(fetchRequest).first {
                savedCharacter.name = character.name
                savedCharacter.avatarUrl = character.image
                savedCharacter.id = Int32(character.id)
                
                try context.save()
            } else {
            }
        } catch {
            print("Error")
        }
    }
    
    func getCharacters() -> [BOCharacter] {
        guard let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext else {
            return []
        }
        
        do {
            let characters = try context.fetch(BOCharacter.fetchRequest())
            return characters
        } catch {
            print("Failed to fetch data: \(error.localizedDescription)")
            return []
        }
    }
    
    func getCharacterById(_ id: Int) -> BOCharacter? {
        guard let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext else {
            return nil
        }
        
        let fetchRequest: NSFetchRequest<BOCharacter> = BOCharacter.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", id)
        
        do {
            if let savedCharacter = try context.fetch(fetchRequest).first {
                return savedCharacter
            } else {
                return nil
            }
        } catch {
            return nil
        }
    }
}
