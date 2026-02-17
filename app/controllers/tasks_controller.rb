class TasksController < ApplicationController

  # Controller for managing tasks for the authenticated user
  # All actions operate on tasks belonging to `current_user`.

  # GET /tasks
  # Returns a list of tasks that belong to the `current_user`.
  def index
    render json: current_user.tasks
  end

  # GET /tasks/:id
  # Returns the requested task if it belongs to `current_user`, otherwise responds with 404.
  def show
    begin
      set_task
      if @task.user == current_user
        render json: @task
      else
        render json: { error: "No task found" }, status: :not_found
      end
    rescue ActiveRecord::RecordNotFound
      render json: { error: "No task found" }, status: :not_found
    end
  end

  # POST /tasks
  # Creates a new task associated with `current_user`.
  def create
    task = current_user.tasks.new(task_params)
    if task.save
      render json: task, status: :created
    else
      render json: {
        errors: task.errors.full_messages
      }, status: :unprocessable_entity
    end
  end


  # PATCH/PUT /tasks/:id
  # Updates the specified task if it belongs to `current_user`.
  def update
    begin
      set_task
      if @task.user == current_user
        @task.update!(task_params)
        render json: @task
      else
        render json: { error: "No task found" }, status: :not_found
      end
    rescue ActiveRecord::RecordNotFound
      render json: { error: "No task found" }, status: :not_found
    rescue ActiveRecord::RecordInvalid => e
      render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /tasks/:id
  # Deletes the specified task if it belongs to `current_user`.
  def destroy
    begin
      set_task
      if @task.user == current_user
        @task.destroy
        render json: { message: "Task deleted successfully" }, status: :ok
      else
        render json: { error: "No task found" }, status: :not_found
      end
    rescue ActiveRecord::RecordNotFound
      render json: { error: "No task found" }, status: :not_found
    end
  end


  private

  # Finds a task for the current user by `params[:id]`.
  # Raises ActiveRecord::RecordNotFound if the task does not exist.
  def set_task
    @task = current_user.tasks.find(params[:id])
  end

  # Strong parameters: permit title, description and status for task create/update.
  def task_params
    params.permit(:title, :description, :status)
  end
end
