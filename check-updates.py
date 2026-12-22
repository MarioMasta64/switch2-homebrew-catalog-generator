import urllib.request, json
import sys, getopt
import os
import requests
from pathlib import Path

github = sys.argv[1]
old_version = sys.argv[2]
path = sys.argv[3]

def touch(path):
    with open(path, 'a'):
        os.utime(path, None)

username = 'MarioMasta64'
with open('DONOTUPLOAD') as f:
    for line in f:
        token = line.strip()

with requests.get(sys.argv[1], auth=(username,token)) as url:

#with urllib.request.urlopen(sys.argv[1]) as url:
    #print(sys.argv[1])
    #data = json.loads(url.read().decode())
    data = url.json()
    #print(data)
    latest_url = data['html_url']
    print(latest_url)
    version = latest_url.rsplit("/", 1)[-1]
    if version[0] == 'v':
        version = version[1:]
    print(version)
    versionfilenro = Path(path + '/' + version + '.nro.txt')
    versionfileiza = Path(path + '/' + version + '.iza.txt')
    versionfilezip = Path(path + '/' + version + '.zip.txt')
    if versionfilenro.exists():
        print(versionfilenro)
        print("nro saved")
    else:
        if versionfileiza.exists():
            print(versionfileiza)
            print("iza saved")
        else:
            if versionfilezip.exists():
                print(versionfileiza)
                print("zip saved")
            else:
                print("File missing download from " + latest_url)
                with open('outdated.txt', "a") as outdatedfile:
                    outdatedfile.write(latest_url + "\n")