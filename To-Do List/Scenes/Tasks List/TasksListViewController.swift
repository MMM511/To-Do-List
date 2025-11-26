//
//  TasksListViewController.swift
//  To-Do List
//
//  Created by Hamada Mahmoud on 25/11/2025.
//

import UIKit
import CoreData

class TasksListViewController: UIViewController {
    @IBOutlet weak var notesTableView: UITableView!
    
    var tasks: [Task] = []
    var persistentContainer: NSPersistentContainer!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "My Tasks"
        
        fetchTasks()
        setupTableView()
        setupNavigationItem()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchTasks()
    }
    
    private func setupTableView() {
        notesTableView.register(UINib(nibName: "TasksListTableViewCell", bundle: nil), forCellReuseIdentifier: "TasksListTableViewCell")
        notesTableView.allowsSelection = false
        notesTableView.dataSource = self
        notesTableView.delegate = self
        
    }
    
    func setupNavigationItem() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addNewTask))
    }
    
    @objc func addNewTask() {
        let vc = AddTaskViewController(nibName: "AddTaskViewController", bundle: nil)
        navigationController?.pushViewController(vc, animated: true)
        
    }
    
    private func fetchTasks() {
        persistentContainer = NSPersistentContainer(name: "Model")
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                print("Failed to load persistent stores: \(error.localizedDescription)")
            }
        }
        let context = persistentContainer.viewContext
        let fetchRequest: NSFetchRequest<Task> = Task.fetchRequest()
        
        do {
            tasks = try context.fetch(fetchRequest)
            print("Tasks fetched: \(tasks.count)")
            notesTableView.reloadData()
        } catch {
            print("Failed to fetch Tasks: \(error.localizedDescription)")
        }
    }
    
}

extension TasksListViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = notesTableView.dequeueReusableCell(withIdentifier: "TasksListTableViewCell", for: indexPath) as? TasksListTableViewCell else { return UITableViewCell() }
        
        let task = tasks[indexPath.row]
        cell.configureCell(with: task)
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 140
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete"){ _, _, completionHandler in
            let context = self.persistentContainer.viewContext
            
            
            let taskToDelete = self.tasks[indexPath.row]
            
            
            context.delete(taskToDelete)
            
            do {
                try context.save()
                print("Task deleted successfully.")
            } catch {
                print("Failed to delete task: \(error.localizedDescription)")
                completionHandler(false)
                return
            }
            
            
            self.tasks.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            
            completionHandler(true)
        }
        
        deleteAction.image = UIImage(systemName: "trash.fill")
        
        deleteAction.backgroundColor = .systemRed
        
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        configuration.performsFirstActionWithFullSwipe = true
        
        return configuration
    }
}
