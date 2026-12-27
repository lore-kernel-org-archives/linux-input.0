Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346021;
	b=ZJmcRqSM9b0sSX1D62cyPwPekd/vDtRdVHQuHqYu542y3tqHIb8TW7QNXODAay/AIM/7
	 C6Nxdl4PrhyApMqjpDL5ldFU8gcSSw+3f3WmBtUhVBctfra8X6R6g6UREBgTZwhRC3/1N
	 /77U6MD2V1bCQ6fVmAtqHiQnp1kVt9rT+tli4MVqFiO/FMCJy5r4bu9bL8OGIobqFuw9c
	 r4rBLOYHLEcNHu1uCkyZt0jfBQxUzPRjGNnlwNWEIcjLzDcZKpY4j3B4fjrvKOc4LiqAP
	 8V3EgPtI5wHHdsOzAGHeKa/l/rgpcoCHWo6GLKVm7kWHCc6pIAy3koBW+ke1JCE3MRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346021;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=y59c57wXfCpQzkL3zYcB26RTky6fZnyejTsGsTBf+y0=;
	b=5T3u8W8D3EoeVPAWjF+YhpaoJxktzX5+BK+O8Nxhn9umXGfPUvmt8VHulpii86dCakmg
	 poJ/ExCK039tx+UkiL17YxvSCiYM3vgQZ4A/PCmJYuQ7aNFyBLKgN+JIqJ6Q+HBIWkUPU
	 cMosJCSdP5oUVTfkymfey6cXMD4xE5luEHzWD26WuDWsDzgz8fo+ckSyv5cTq7L8KQmsy
	 wSED/YmEzaDgyCqTUaVJPH7nUbkRS5SvGbQv09GTx9JhN4cqrRpJO85Qt1DwuPMmUjCYW
	 c44/59udGzSTdYgmbb/tNxA8suNh59aWSr8QdpGkxligzMA+AudVYBI4buFet1jP+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643DF606A31F
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 04:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8665c39f9a8so5174507a34.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 20:33:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346020; x=1798950820;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y59c57wXfCpQzkL3zYcB26RTky6fZnyejTsGsTBf+y0=;
        b=0DCsbi1KveOh+yChmmOuivu06ySe3tXVfY6vBkHncH3aCikZfCZ1o/M15A9PZI1cu6
         Aku1429RaYh1uuOFdvUJOTjuJBlzSdelHbG4WiNdBWgqv4/UvmskCdi/vUPDazahgiFP
         GI/Af/wwy0OElwttdkMOptYTo+jVz/+T9vzhs7lBGfXkDNR51aynihtpBZjpi8NZesV9
         Uvh0IIpjnT7VeY0cBBLfJYKvxEVn59Cqa31kl55uzvZnS4Y3MAvMCnjJ3ZVD22uGkyM4
         gASCrsNoMjTUtwjQyF+e7lLk9Ivk5xMbFf3PN6Bk8v2cMa/tCMfSIg8hV2kkr3A1dXvh
         1M1g==
X-Gm-Message-State: AB4q+uG6N81u8zy/q4KMObPwN+9Fcx32MLtzl0ELyWODMKy/dcVeeVKi
	oGxNHWVd6LSVuSiBHNGHi+Ig9kufx8WQK+KGI6jYDk+8Kx5Nw7fB/hyimejVICJOn2KSvMYPI1c
	lXJ59rITPMJ3noii838XQViyPqAFxyV9t586SAUCOII8h6ZACA5UYhh3/8EM=
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:14c2:b0:580:87c6:877 with SMTP id
 5614622812f47-589a2d4062cmr14336898b6e.26.1798346020546; Sat, 26 Dec 2026
 20:33:40 -0800 (PST)
Date: Sat, 26 Dec 2026 20:33:40 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b309524.cb0b2b3a.6cf20.0069.GAE@google.com>
Subject: [syzbot] Monthly input report (Dec 2026)
From: syzbot <syzbot+list8029cf6ba2d08ceb3774@syzkaller.appspotmail.com>
To: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello input maintainers/developers,

This is a 31-day syzbot report for the input subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/input

During the period, 1 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 87 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 657     Yes   possible deadlock in __kernfs_remove (3)
                  https://syzkaller.appspot.com/bug?extid=1075f6dc93f398c1857e
<2> 44      Yes   INFO: task hung in devres_release_group (2)
                  https://syzkaller.appspot.com/bug?extid=d789904ff97c2f3dac88
<3> 22      Yes   BUG: sleeping function called from invalid context in __hid_request
                  https://syzkaller.appspot.com/bug?extid=912222e4cb82423535fa
<4> 6       Yes   general protection fault in input_ff_flush
                  https://syzkaller.appspot.com/bug?extid=788733b16e87faa63deb
<5> 5       Yes   memory leak in __usbhid_submit_report (2)
                  https://syzkaller.appspot.com/bug?extid=e2c057ea576d2644e2be

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
