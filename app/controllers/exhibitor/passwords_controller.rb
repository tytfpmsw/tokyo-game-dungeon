# frozen_string_literal: true

# ログイン前のパスワードリセット（deviseのrecoverable）
# ログイン後のパスワード変更は Exhibitor::PasswordChangesController
class Exhibitor::PasswordsController < Devise::PasswordsController
end
