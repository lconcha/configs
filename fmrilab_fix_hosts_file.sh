#!/bin/bash

scriptDir=$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")
fullHosts=${scriptDir}/fmrilab_hosts.txt


if [ ! -r "$fullHosts" ]; then
  echo "ERROR: cannot read $fullHosts" >&2
  exit 1
fi

tmphosts=/tmp/tmphosts_$$

echo "127.0.0.1	localhost" > $tmphosts
#echo "127.0.1.1	`uname -n`.inb.unam.mx	`uname -n`" >> $tmphosts
cat $fullHosts >> $tmphosts 

echo ""
cat $tmphosts

cp /etc/hosts /etc/hosts.old
mv $tmphosts /etc/hosts
