# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_10_170359) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "affiliate_clicks", force: :cascade do |t|
    t.bigint "affiliate_id", null: false
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.index ["affiliate_id"], name: "index_affiliate_clicks_on_affiliate_id"
    t.index ["course_id"], name: "index_affiliate_clicks_on_course_id"
  end

  create_table "affiliate_sales", force: :cascade do |t|
    t.bigint "affiliate_id", null: false
    t.decimal "commission"
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.bigint "enrollment_id", null: false
    t.datetime "updated_at", null: false
    t.index ["affiliate_id"], name: "index_affiliate_sales_on_affiliate_id"
    t.index ["course_id"], name: "index_affiliate_sales_on_course_id"
    t.index ["enrollment_id"], name: "index_affiliate_sales_on_enrollment_id"
  end

  create_table "affiliates", force: :cascade do |t|
    t.decimal "balance"
    t.string "code"
    t.decimal "commission_rate"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_affiliates_on_user_id"
  end

  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_categories_on_name", unique: true
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "coupons", force: :cascade do |t|
    t.boolean "active"
    t.string "code"
    t.datetime "created_at", null: false
    t.string "discount_type"
    t.decimal "discount_value"
    t.datetime "expires_at"
    t.decimal "minimum_amount"
    t.datetime "updated_at", null: false
    t.integer "usage_limit"
    t.integer "used_count"
    t.index ["code"], name: "index_coupons_on_code", unique: true
  end

  create_table "course_modules", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.integer "position"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_course_modules_on_course_id"
  end

  create_table "courses", force: :cascade do |t|
    t.boolean "archived", default: false
    t.bigint "category_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.bigint "instrutor_id", null: false
    t.decimal "price", precision: 10, scale: 2
    t.string "slug"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_courses_on_category_id"
    t.index ["instrutor_id"], name: "index_courses_on_instrutor_id"
    t.index ["slug"], name: "index_courses_on_slug", unique: true
  end

  create_table "enrollments", force: :cascade do |t|
    t.bigint "coupon_id"
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["coupon_id"], name: "index_enrollments_on_coupon_id"
    t.index ["course_id"], name: "index_enrollments_on_course_id"
    t.index ["user_id"], name: "index_enrollments_on_user_id"
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.datetime "created_at"
    t.string "scope"
    t.string "slug", null: false
    t.integer "sluggable_id", null: false
    t.string "sluggable_type", limit: 50
    t.index ["slug", "sluggable_type", "scope"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type_and_scope", unique: true
    t.index ["slug", "sluggable_type"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type"
    t.index ["sluggable_type", "sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_type_and_sluggable_id"
  end

  create_table "lesson_comments", force: :cascade do |t|
    t.text "comment"
    t.datetime "created_at", null: false
    t.bigint "lesson_id", null: false
    t.bigint "review_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["lesson_id"], name: "index_lesson_comments_on_lesson_id"
    t.index ["review_id"], name: "index_lesson_comments_on_review_id"
    t.index ["user_id"], name: "index_lesson_comments_on_user_id"
  end

  create_table "lesson_progresses", force: :cascade do |t|
    t.boolean "completed"
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.bigint "lesson_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["lesson_id"], name: "index_lesson_progresses_on_lesson_id"
    t.index ["user_id"], name: "index_lesson_progresses_on_user_id"
  end

  create_table "lessons", force: :cascade do |t|
    t.bigint "course_module_id", null: false
    t.datetime "created_at", null: false
    t.boolean "is_preview"
    t.integer "position"
    t.string "slug"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["course_module_id"], name: "index_lessons_on_course_module_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.text "comment"
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.integer "rating"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["course_id"], name: "index_reviews_on_course_id"
    t.index ["user_id"], name: "index_reviews_on_user_id"
  end

  create_table "roles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.bigint "resource_id"
    t.string "resource_type"
    t.datetime "updated_at", null: false
    t.index ["name", "resource_type", "resource_id"], name: "index_roles_on_name_and_resource_type_and_resource_id"
    t.index ["resource_type", "resource_id"], name: "index_roles_on_resource"
  end

  create_table "transactions", force: :cascade do |t|
    t.decimal "amount"
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.bigint "enrollment_id"
    t.string "status"
    t.string "transaction_type"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["course_id"], name: "index_transactions_on_course_id"
    t.index ["enrollment_id"], name: "index_transactions_on_enrollment_id"
    t.index ["user_id"], name: "index_transactions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.decimal "balance", precision: 10, scale: 2, default: "50.0"
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "users_roles", id: false, force: :cascade do |t|
    t.bigint "role_id"
    t.bigint "user_id"
    t.index ["role_id"], name: "index_users_roles_on_role_id"
    t.index ["user_id", "role_id"], name: "index_users_roles_on_user_id_and_role_id"
    t.index ["user_id"], name: "index_users_roles_on_user_id"
  end

  create_table "withdrawals", force: :cascade do |t|
    t.bigint "affiliate_id", null: false
    t.decimal "amount"
    t.datetime "created_at", null: false
    t.text "notes"
    t.datetime "processed_at"
    t.bigint "processed_by_id"
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["affiliate_id"], name: "index_withdrawals_on_affiliate_id"
    t.index ["processed_by_id"], name: "index_withdrawals_on_processed_by_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "affiliate_clicks", "affiliates"
  add_foreign_key "affiliate_clicks", "courses"
  add_foreign_key "affiliate_sales", "affiliates"
  add_foreign_key "affiliate_sales", "courses"
  add_foreign_key "affiliate_sales", "enrollments"
  add_foreign_key "affiliates", "users"
  add_foreign_key "course_modules", "courses"
  add_foreign_key "courses", "categories"
  add_foreign_key "courses", "users", column: "instrutor_id"
  add_foreign_key "enrollments", "coupons"
  add_foreign_key "enrollments", "courses"
  add_foreign_key "enrollments", "users"
  add_foreign_key "lesson_comments", "lessons"
  add_foreign_key "lesson_comments", "reviews"
  add_foreign_key "lesson_comments", "users"
  add_foreign_key "lesson_progresses", "lessons"
  add_foreign_key "lesson_progresses", "users"
  add_foreign_key "lessons", "course_modules"
  add_foreign_key "reviews", "courses"
  add_foreign_key "reviews", "users"
  add_foreign_key "transactions", "courses"
  add_foreign_key "transactions", "enrollments"
  add_foreign_key "transactions", "users"
  add_foreign_key "withdrawals", "affiliates"
  add_foreign_key "withdrawals", "users", column: "processed_by_id"
end
