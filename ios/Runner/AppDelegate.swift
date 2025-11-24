import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let commentsChannel = FlutterMethodChannel(name: "com.pinapp.social/comments",
                                               binaryMessenger: controller.binaryMessenger)
    
    commentsChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      
      if call.method == "getComments" {
        guard let args = call.arguments as? Dictionary<String, Any>,
              let postId = args["postId"] as? Int else {
          result(FlutterError(code: "INVALID_ARGUMENT",
                            message: "postId es requerido",
                            details: nil))
          return
        }
        
        // Ejecutar petición HTTP en background
        DispatchQueue.global(qos: .background).async {
          self.fetchComments(postId: postId) { comments, error in
            DispatchQueue.main.async {
              if let error = error {
                result(FlutterError(code: "FETCH_ERROR",
                                  message: "Error al obtener comentarios: \(error.localizedDescription)",
                                  details: nil))
              } else {
                result(comments)
              }
            }
          }
        }
      } else {
        result(FlutterMethodNotImplemented)
      }
    })
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
  
  private func fetchComments(postId: Int, completion: @escaping ([[String: Any]]?, Error?) -> Void) {
    let urlString = "https://jsonplaceholder.typicode.com/comments?postId=\(postId)"
    guard let url = URL(string: urlString) else {
      completion(nil, NSError(domain: "Invalid URL", code: -1, userInfo: nil))
      return
    }
    
    let task = URLSession.shared.dataTask(with: url) { data, response, error in
      if let error = error {
        completion(nil, error)
        return
      }
      
      guard let data = data else {
        completion(nil, NSError(domain: "No data", code: -1, userInfo: nil))
        return
      }
      
      do {
        if let jsonArray = try JSONSerialization.jsonObject(with: data, options: []) as? [[String: Any]] {
          completion(jsonArray, nil)
        } else {
          completion(nil, NSError(domain: "Invalid JSON format", code: -1, userInfo: nil))
        }
      } catch {
        completion(nil, error)
      }
    }
    
    task.resume()
  }
}
