Vagrant.configure("2") do |config|
  config.ssh.insert_key = false

  ### AWX VM (Ubuntu 22.04) ###
  config.vm.define "awx" do |awx|
    awx.vm.box = "ubuntu/jammy64"
    awx.vm.hostname = "awx"
    awx.vm.network "private_network", ip: "192.168.56.18"
    awx.vm.network "forwarded_port", guest: 8080, host: 8080

    awx.vm.provider "virtualbox" do |vb|
      vb.memory = 8192
      vb.cpus = 4
    end
  end
end
