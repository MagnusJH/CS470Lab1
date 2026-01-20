# create log file
logfile="script.log"
touch $logfile

log () {
    echo "[$(date '+%m-%d-%y:%H-%M-%S')] $1" >> $logfile
}

log "Script Started"

# make the new directory
maindir=$(date '+%m-%d-%y:%H-%M-%S')
mkdir "$maindir"
log "Created Main File: $maindir"

# make all subdirectories and text files
for i in {101..110}; do 
    mkdir "$maindir/file$i"
    log "Created File: /file$i"
    for j in {501..510}; do 
        touch "$maindir/file$i/tuser$j.txt"
        log "Created File: /file$i/tuser$j.txt"
        echo "Python" > "$maindir/file$i/tuser$j.txt"
    done
done

log "Script Finished"