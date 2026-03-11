module ApplicationHelper
  def sidebar_link_class(path)
    current = request.path
    active = "bg-indigo-50 border-indigo-500 text-indigo-700 group flex items-center px-3 py-2 text-sm font-medium rounded-md border-l-4"
    inactive = "text-gray-700 hover:text-gray-900 hover:bg-gray-50 group flex items-center px-3 py-2 text-sm font-medium rounded-md"
    current == path ? active : inactive
  end
end
