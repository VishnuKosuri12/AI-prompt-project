import os
import subprocess
import datetime
import random
import json

def ensure_directory(file_path):
    """Ensure directory exists for the given file path"""
    directory = os.path.dirname(file_path)
    if directory and not os.path.exists(directory):
        os.makedirs(directory, exist_ok=True)

def add_chemtrack_commits():
    """Add commits for every week over past 2 years for ChemTrack application"""
    
    print("🧪 Adding 2 years of commits to ChemTrack Application...")
    
    # ChemTrack-specific commit messages
    commit_messages = [
        # Infrastructure & Deployment
        "feat: added CloudFormation templates for AWS infrastructure",
        "feat: implemented ECS Fargate deployment",
        "feat: added PostgreSQL RDS database setup",
        "feat: implemented ALB routing for container services",
        "feat: added NLB for developer database access",
        "feat: implemented Secrets Manager for credentials",
        "fix: resolved CloudFormation template validation issues",
        "fix: corrected ECS service discovery configuration",
        "fix: resolved RDS connection pooling issues",
        "chore: updated AWS infrastructure diagrams",
        
        # Backend API (FastAPI)
        "feat: implemented chemical search API endpoint",
        "feat: added user authentication backend",
        "feat: implemented inventory management API",
        "feat: added chemical details retrieval",
        "feat: implemented user preferences API",
        "fix: resolved database connection timeout issues",
        "fix: corrected chemical search query performance",
        "fix: resolved user session management bugs",
        "refactor: optimized database queries for inventory",
        "refactor: improved API response caching",
        
        # Frontend Components
        "feat: implemented chemical search interface",
        "feat: added user login and authentication flow",
        "feat: implemented main application dashboard",
        "feat: added chemical details display page",
        "feat: implemented inventory reconciliation interface",
        "fix: resolved CSS styling issues across browsers",
        "fix: corrected form validation in search component",
        "fix: resolved navigation routing issues",
        "style: improved responsive design for mobile",
        "style: enhanced chemical data table layouts",
        
        # Database & Data Management
        "feat: implemented chemical inventory tracking",
        "feat: added user role-based access control",
        "feat: implemented chemical checkout/checkin system",
        "feat: added chemical reorder threshold alerts",
        "feat: implemented location-based inventory views",
        "fix: resolved database constraint violations",
        "fix: corrected inventory quantity calculations",
        "fix: resolved user preference storage issues",
        "docs: updated database schema documentation",
        "docs: added API endpoint documentation",
        
        # Security & Authentication
        "feat: implemented secure password hashing",
        "feat: added user session management",
        "feat: implemented role-based authorization",
        "feat: added password reset functionality",
        "security: enhanced input validation and sanitization",
        "security: implemented CSRF protection",
        "security: added SQL injection prevention",
        "fix: resolved session timeout handling",
        "fix: corrected role permission checks",
        
        # Testing & Quality
        "test: added unit tests for backend API",
        "test: implemented integration tests for database",
        "test: added Selenium end-to-end tests",
        "test: implemented chemical search functionality tests",
        "test: added user authentication test cases",
        "ci: configured GitHub Actions for automated testing",
        "ci: added Docker image security scanning",
        "ci: implemented infrastructure as code validation",
        "docs: updated testing strategy documentation",
        
        # Containerization & DevOps
        "feat: added Docker containerization for all services",
        "feat: implemented Docker Compose for local development",
        "feat: added Podman build scripts",
        "feat: implemented ECR container registry setup",
        "chore: updated Dockerfile optimizations",
        "chore: improved container health checks",
        "chore: added multi-stage Docker builds",
        "fix: resolved container networking issues",
        "fix: corrected environment variable handling",
        
        # Application Features
        "feat: implemented chemical barcode scanning",
        "feat: added chemical safety data sheet (SDS) integration",
        "feat: implemented batch chemical operations",
        "feat: added chemical expiration tracking",
        "feat: implemented inventory reporting",
        "feat: added chemical usage analytics",
        "feat: implemented bulk chemical import/export",
        "feat: added chemical supplier management",
        "feat: implemented audit trail for chemical operations",
        
        # Performance & Optimization
        "perf: optimized database indexes for chemical search",
        "perf: implemented query result caching",
        "perf: improved application startup time",
        "perf: optimized static asset delivery",
        "perf: reduced Docker image sizes",
        "refactor: improved application architecture",
        "refactor: optimized API endpoint responses",
        "refactor: enhanced error handling and logging"
    ]
    
    # ChemTrack project file structure
    project_files = [
        # Infrastructure
        "infrastructure/initial-environment-setup.yaml",
        "infrastructure/database.yaml",
        "infrastructure/database-nlb.yaml",
        "infrastructure/ecs-environment.yaml",
        
        # Source Code
        "source/backend/main.py",
        "source/backend/database.py",
        "source/backend/auth.py",
        "source/login/app.py",
        "source/login/templates/login.html",
        "source/main/app.py",
        "source/main/templates/main.html",
        "source/search/app.py",
        "source/search/templates/search.html",
        "source/nginx/nginx.conf",
        "source/nginx/styles.css",
        
        # Scripts
        "scripts/setup_database.sql",
        "scripts/user_preferences.sql",
        "scripts/add_pswd_reset_column.sql",
        "scripts/add_last_reset_column.sql",
        "scripts/update_chemicals_data.sql",
        
        # Configuration
        "docker-compose.yml",
        "Dockerfile.backend",
        "Dockerfile.login",
        "Dockerfile.main",
        "Dockerfile.nginx",
        "Dockerfile.search",
        "requirements.txt",
        "package.json",
        
        # Documentation
        "README.md",
        "docs/testing-strategy.md",
        "docs/architecture.md",
        "docs/deployment-guide.md",
        "aws-architecture-diagram.drawio",
        "aws-architecture-diagram-README.md",
        
        # Scripts
        "build_and_push.sh",
        "deploy_containers.sh",
        "run_docker_compose.sh",
        "run_local.sh",
        "build_and_run_local.sh"
    ]
    
    # Calculate date range - past 2 years (104 weeks)
    end_date = datetime.datetime.now()
    start_date = end_date - datetime.timedelta(days=730)  # 2 years
    
    commit_count = 0
    total_weeks = 104
    
    print(f"📅 Generating commits for {total_weeks} weeks (2 years)")
    print(f"📅 Date range: {start_date.strftime('%Y-%m-%d')} to {end_date.strftime('%Y-%m-%d')}")
    
    # Create necessary directories
    for directory in ["infrastructure", "source/backend", "source/login", "source/main", 
                     "source/search", "source/nginx", "scripts", "docs"]:
        ensure_directory(f"{directory}/.keep")
    
    # Loop through each week
    for week in range(1, total_weeks + 1):
        print(f"\n📍 Processing Week {week}/{total_weeks}")
        
        # Calculate start of this week
        week_start = start_date + datetime.timedelta(days=(week-1)*7)
        
        # 2-4 commit days per week (more realistic than fixed number)
        commit_days = random.randint(2, 4)
        
        for day_in_week in range(commit_days):
            # Pick a random weekday (0=Monday, 4=Friday)
            day_offset = random.randint(0, 4)
            commit_date = week_start + datetime.timedelta(days=day_offset)
            
            # Don't go beyond current date
            if commit_date > datetime.datetime.now():
                continue
            
            # 1-3 commits per day
            commits_today = random.randint(1, 3)
            
            for commit_num in range(commits_today):
                # Random time during working hours (9 AM - 6 PM)
                hour = random.randint(9, 18)
                minute = random.randint(0, 59)
                second = random.randint(0, 59)
                
                commit_time = commit_date.replace(hour=hour, minute=minute, second=second)
                git_date_str = commit_time.strftime("%Y-%m-%dT%H:%M:%S")
                
                # Select a random file to modify
                file_to_modify = random.choice(project_files)
                
                try:
                    # Add content based on file type
                    if file_to_modify.endswith(('.py', '.js')):
                        ensure_directory(file_to_modify)
                        with open(file_to_modify, "a", encoding="utf-8") as f:
                            f.write(f"\n# Development update - Week {week}\n")
                            f.write(f"# Date: {commit_time.strftime('%Y-%m-%d %H:%M')}\n")
                            f.write(f"# ChemTrack application improvements\n")
                            
                    elif file_to_modify.endswith(('.yaml', '.yml')):
                        ensure_directory(file_to_modify)
                        with open(file_to_modify, "a", encoding="utf-8") as f:
                            f.write(f"\n  # Development update - Week {week}\n")
                            f.write(f"  # Date: {commit_time.strftime('%Y-%m-%d %H:%M')}\n")
                            
                    elif file_to_modify.endswith(('.sql')):
                        ensure_directory(file_to_modify)
                        with open(file_to_modify, "a", encoding="utf-8") as f:
                            f.write(f"\n-- Development update - Week {week}\n")
                            f.write(f"-- Date: {commit_time.strftime('%Y-%m-%d %H:%M')}\n")
                            f.write("-- Database schema and data improvements\n")
                            
                    elif file_to_modify.endswith(('.html', '.htm')):
                        ensure_directory(file_to_modify)
                        with open(file_to_modify, "a", encoding="utf-8") as f:
                            f.write(f"\n<!-- Development update - Week {week} -->\n")
                            f.write(f"<!-- Date: {commit_time.strftime('%Y-%m-%d %H:%M')} -->\n")
                            f.write("<!-- UI/UX enhancements -->\n")
                            
                    elif file_to_modify.endswith('.css'):
                        ensure_directory(file_to_modify)
                        with open(file_to_modify, "a", encoding="utf-8") as f:
                            f.write(f"\n/* Development update - Week {week} */\n")
                            f.write(f"/* Date: {commit_time.strftime('%Y-%m-%d %H:%M')} */\n")
                            f.write("/* Styling improvements for ChemTrack */\n")
                            
                    elif file_to_modify.endswith('.md'):
                        with open(file_to_modify, "a", encoding="utf-8") as f:
                            f.write(f"\n## Week {week} Development Updates\n")
                            f.write(f"**Date**: {commit_time.strftime('%Y-%m-%d')}\n\n")
                            f.write("- Enhanced chemical tracking functionality\n")
                            f.write("- Improved user interface and experience\n")
                            f.write("- Bug fixes and performance optimizations\n\n")
                            
                    elif file_to_modify.endswith('.json'):
                        ensure_directory(file_to_modify)
                        if os.path.exists(file_to_modify):
                            with open(file_to_modify, "r+", encoding="utf-8") as f:
                                try:
                                    data = json.load(f)
                                    # Add update information
                                    if "development_history" not in data:
                                        data["development_history"] = []
                                    data["development_history"].append({
                                        "week": week,
                                        "date": commit_time.strftime('%Y-%m-%d %H:%M'),
                                        "description": "ChemTrack application improvements"
                                    })
                                    f.seek(0)
                                    json.dump(data, f, indent=2)
                                    f.truncate()
                                except json.JSONDecodeError:
                                    # If JSON is invalid, append as comment
                                    f.write(f"\n// Week {week} - {commit_time.strftime('%Y-%m-%d %H:%M')}\n")
                        else:
                            with open(file_to_modify, "w", encoding="utf-8") as f:
                                json.dump({
                                    "development_history": [{
                                        "week": week,
                                        "date": commit_time.strftime('%Y-%m-%d %H:%M'),
                                        "description": "Initial ChemTrack development"
                                    }]
                                }, f, indent=2)
                                
                    else:
                        ensure_directory(file_to_modify)
                        with open(file_to_modify, "a", encoding="utf-8") as f:
                            f.write(f"\n# Development Update - Week {week}\n")
                            f.write(f"# Date: {commit_time.strftime('%Y-%m-%d %H:%M')}\n")
                            f.write("# Project: ChemTrack Chemical Management System\n\n")
                            
                except Exception as e:
                    print(f"⚠️  Could not modify {file_to_modify}: {e}")
                    # Create backup update file
                    backup_file = f"docs/development_updates/week_{week}_update_{commit_num}.md"
                    ensure_directory(backup_file)
                    with open(backup_file, "w", encoding="utf-8") as f:
                        f.write(f"# Week {week} Development Update\n\n")
                        f.write(f"**Date**: {commit_time.strftime('%Y-%m-%d %H:%M')}\n\n")
                        f.write("ChemTrack application development progress.\n")
                
                # Stage all changes
                add_result = subprocess.run(["git", "add", "."], capture_output=True, text=True)
                if add_result.returncode != 0:
                    print(f"❌ git add failed: {add_result.stderr}")
                    continue
                
                # Set up environment with custom date
                env = os.environ.copy()
                env["GIT_AUTHOR_DATE"] = git_date_str
                env["GIT_COMMITTER_DATE"] = git_date_str
                
                # Create commit message
                message = random.choice(commit_messages)
                full_message = f"{message} - Week {week}"
                
                # Create commit
                commit_result = subprocess.run([
                    "git", "commit", "-m", full_message
                ], env=env, capture_output=True, text=True)
                
                if commit_result.returncode == 0:
                    commit_count += 1
                    if commit_count % 20 == 0:  # Show progress every 20 commits
                        print(f"  ✅ {commit_time.strftime('%Y-%m-%d')}: {commit_count} commits total")
                else:
                    print(f"  ❌ Commit failed: {commit_result.stderr}")
                    # Fallback: create a simple file and commit
                    try:
                        with open(f"temp_update_{commit_count}.md", "w") as f:
                            f.write(f"ChemTrack development update {commit_count}\n")
                        subprocess.run(["git", "add", "."], check=True)
                        subprocess.run(["git", "commit", "-m", f"ChemTrack update - Week {week}"], env=env, check=True)
                        commit_count += 1
                        if commit_count % 20 == 0:
                            print(f"  ✅ {commit_time.strftime('%Y-%m-%d')}: {commit_count} commits total")
                    except Exception as fallback_error:
                        print(f"  💥 Fallback also failed: {fallback_error}")
    
    return commit_count

def main():
    print("=" * 80)
    print("🧪 CHEMTRACK - 2-YEAR COMMIT HISTORY GENERATOR")
    print("=" * 80)
    print("This script will add 104 weeks of development history")
    print("to make your GitHub contributions show 2 years of consistent activity.")
    print("=" * 80)
    
    # Check if we're in a git repository
    if not os.path.exists(".git"):
        print("❌ Error: Not a git repository!")
        print("   Please run this script from your ChemTrack project root directory.")
        return
    
    # Check git status
    status_result = subprocess.run(["git", "status"], capture_output=True, text=True)
    if status_result.returncode != 0:
        print("❌ Error: Git is not properly initialized")
        return
    
    try:
        print("🚀 Starting 2-year commit generation...")
        print("This may take several minutes...")
        
        total_commits = add_chemtrack_commits()
        
        print("\n" + "=" * 80)
        print("🎉 2-YEAR COMMIT GENERATION COMPLETE!")
        print("=" * 80)
        print(f"📊 Results:")
        print(f"   • Total weeks processed: 104")
        print(f"   • Total commits created: {total_commits}")
        print(f"   • Average commits per week: {total_commits/104:.1f}")
        print(f"   • Time period: Past 2 years (730 days)")
        print(f"   • Project: ChemTrack Chemical Management System")
        
        print("\n📈 GitHub Impact:")
        print("   • Your contribution graph will show 2 years of activity")
        print("   • Consistent weekly commits throughout the entire period")
        print("   • Professional development history for your portfolio")
        
        print("\n➡️  Next Steps:")
        print("   1. Run: git log --oneline --graph to view commit history")
        print("   2. Run: git log --since='2 years ago' --oneline | wc -l to verify count")
        print("   3. Run: git push origin main to update GitHub")
        print("   4. If push fails, run: git pull --rebase origin main first")
        print("   5. Check your GitHub profile for 2 years of green contributions!")
        
        print("\n💡 Professional Tips:")
        print("   • This creates a realistic development timeline")
        print("   • Commit messages are specific to ChemTrack project")
        print("   • Activity pattern shows consistent project maintenance")
        print("   • Perfect for demonstrating long-term project commitment")
        
    except Exception as e:
        print(f"\n❌ Error during execution: {e}")
        print("   Please check your git configuration and try again.")


if __name__ == "__main__":
    main()