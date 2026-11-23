IGNORE_FILES = ['Rakefile', 'Makefile', 'install.sh', 'README.markdown', '.gitignore', 'extras']
VARIANTS = [ "auctionet" ]
FILES_NOT_USED_IN_SHARED_ENVIRONMENT = [ "gitconfig" ]

def error(text) STDERR.puts "!  #{text}" end
def info(text, prefix="*") STDOUT.puts "#{prefix}  #{text}" end
def info_cmd(text) info(text, ">") end
def info_rm(text) info(text, "x") end

def variant_of(basename)
  VARIANTS.find { |variant| basename.end_with?(".#{variant}") }
end

# A variant file like gitconfig.auctionet is installed as ~/.gitconfig.local.
def destination_for(basename, variant)
  name = variant ? "#{basename.delete_suffix(".#{variant}")}.local" : basename

  File.expand_path("~/.#{name}")
end

desc "Install dotfiles."
task :default => :install do
end

desc "Install dotfiles."
task :install do
  system "git submodule init && git submodule update"

  Dir["*"].each do |file|
    source = File.join(Dir.pwd, file)
    basename = File.basename(source)
    next if IGNORE_FILES.include?(basename)
    next if FILES_NOT_USED_IN_SHARED_ENVIRONMENT.include?(basename) && ENV["USER"] == "mob"

    variant = variant_of(basename)
    destination = destination_for(basename, variant)

    if variant && ENV["VARIANT"] != variant
      if File.symlink?(destination) && File.readlink(destination) == source
        info_rm "Removing symlink #{destination} (not part of this variant)"
        FileUtils.rm(destination)
      end

      next
    end

    if File.symlink?(destination)
      symlink_to = File.readlink(destination)
      info_rm "Removing symlink #{destination} --> #{symlink_to}" if symlink_to != source
      FileUtils.rm(destination)
    elsif File.exist?(destination) && !STDIN.tty?
      backup = "#{destination}.backup"
      if File.exist?(backup)
        error "#{destination} exists and so does #{backup}. Skipping."
        next
      end

      info_rm "Moving #{destination} to #{backup}."
      FileUtils.mv(destination, backup)
    elsif File.exist?(destination)
      error "#{destination} exists. Will not automatically overwrite a non-symlink. Overwrite (y/n)?"
      print "? "
      if STDIN.gets.match(/^y/i)
        info_rm "Removing #{destination}."
        FileUtils.rm_rf(destination)
      else
        next
      end
    end
    
    contents = File.read(source) rescue ""
    
    if contents.include?('<.replace ')

      info "#{source} has <.replace> placeholders."

      contents.gsub!(/<\.replace (.+?)>/) {
        begin
          File.read(File.expand_path("~/.#{$1}"))
        rescue => e
          error "Could not replace `#{$&}`: #{e.message}"
          ""
        end
      }

      File.open(destination, 'w') {|f| f.write contents }
      info_cmd "wrote file #{destination}"

    else
      
      FileUtils.ln_s(source, destination)
      info_cmd "ln -s #{source} #{destination}"
      
    end
  end
end
