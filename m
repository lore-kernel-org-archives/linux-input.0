Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798487404;
	b=p01XvZ9670EgrjNZwg7YKii82gi7ZPM4NnxGcRKzs6zmJ0sErOaFzQPLvQqjRnr0wk6q
	 QsDNro+2+FBsHv5WwEyQlyf8nNlYjmU1keHTlnCgn2opWIEP5SSc+BR6XRfMQYO5MGP7v
	 HW9ZKKDsX2KkAngFLWyGuHeNsSVz0tOWhrQCpK9RJhCU4hirq9FoBJEgoBN2dNvPZVwTD
	 WfqEOGe7i/cdmgSZbtg1qZALfQXa61LNCnZ0bo/ip4KqXJe2zMLuqQ8JrJG/QNvYyf7iO
	 H4NLJk2zuhVwYIZaAjLe+mYw1AB+cgqckeMt9u1s+wZuevGeNyXC4FVfjCfY+6aHj6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=GDVb8ZvT4HOU6t3Zv5NHX7Qa9UggkOGrwryUCiTUrOw=;
	b=MVtu+3/mVVVGKJ6laO/mGLhQijyf8Ghr3rHu+CYALOyzy0KLpCXtEv4nAUvoka4ovAd5
	 Utc0GCKuunuT/S4O5ga0CVwmUF4cn5ZnY3Qm2x4MgB85vUAG5lhTbEkpwOyId1rUHHqNa
	 PHAwDNEI6BGb0vAduhDUaalSNyUEp5XXSsK+us5BQC6YmCuzAfL5WVS5cb5u2M4qLRW5P
	 AVUsUVZFwXCQkT6QzdOL2kGh32BJyzzAoHpPi3UGgCJZvOSv2A5WPwJX7PS7K2g2i1OJK
	 /u7fwb8sGq1Z0COiqpaCFtYCrUjS4jdQZMvJ+FUvwxYzwgr8CBZwiElru+iAB97aw8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOMTaUNI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04FA606A685
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 19:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04FA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOMTaUNI
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38ada2def17so5279548eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 11:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798487403; cv=none;
        d=google.com; s=arc-20260327;
        b=OoR+q/MNyFUp3eHPvox3QQKF8isTs+Seb8r+D6C3Mfek2Z2Vwcw5m1HRf4nQHbsP6j
         ok4IywWwzJVH5TzHOpV2IR72hf/GDD4QTxPaglkkkGbiVIoLur9x13HNrE1QxOVK1rvy
         +i3Pb2ev+MLh49whiihObw4KLnu4kuyFf57vYe0Jw3YwtxpB5W3xRbAWCaFHiExY4NEX
         yAKmAvVIqaarhxXZFWdN29H6jAp6WrHX4L02TyK3GQqfiWvQh1Dqzh1tpNH+nuU+i37u
         yp1Ux/C+NLTaXoId9RgYFPL8dx7XCQbm0Jqq2GYOugxmblTzPiQn8EGmC5MakEo0Ugn1
         6pkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GDVb8ZvT4HOU6t3Zv5NHX7Qa9UggkOGrwryUCiTUrOw=;
        fh=0jP522J5T84ybiorKP5hU6d3tohfhvxREapdagDWBfA=;
        b=lXWeTKMogAC/Fxi+Qzwyc/sBK01josTXaqQ8Ag8GQ43KmLi6xYU4aZnk1FvrcKSqRQ
         4eME9N9LN4qOcdTC11RAtKiyddmo8lvPJIcAz9h7roy+I5ju7XmM5spopOaP4CHLm0qU
         XOPCc94dpiE0HXxjvFLkLXjA6s+aQfwQZUmw4jeJVoFLwiRRjQDj/S+f34wfrrtdt+CE
         DRK13sEFvvmNQii39miDMqTKDl1SXfY38YmQt+1c2o8hVSTEwlK5lp/QAS1EHO3/CXwm
         jhbI2SFuRsLM9BDlKHgo1x9x2mIe1rumC2iqlW+Xk9htQ53ZrCO/3OtA5Rbnuj61TJzc
         uZFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798487403; x=1799092203; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GDVb8ZvT4HOU6t3Zv5NHX7Qa9UggkOGrwryUCiTUrOw=;
        b=GOMTaUNIQ9STyJXs5G/XQlzsqyoEHpTG7a/cs15KGbwg2gp4BgD7GHq34Z8E1w/xO4
         01yzm6aLUxhK1ipqss5ZCEohMlAcIpBEFMGnHKGCJ8Xp533FR1A/CjNx/KqBbbE/EyYv
         iBMat+n/2ypMQ6qpmRA4JQNq05W117fkMm3WJuTPsvhzpl9g26SphB4NK7348agKAorH
         FM413cIQJgVHVSwv6MiGYgpfP6EGX9PSjTLgVyeZ/7VBjDSN5oyaXHbBMIJZBpQ/Ltk5
         FGFYss4khBfhD9AxK1i3gGctXa+Gx7VLXeshYzdlp4eZeGRkKHaJZoikReANNnilFvZt
         ItQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487403; x=1799092203;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GDVb8ZvT4HOU6t3Zv5NHX7Qa9UggkOGrwryUCiTUrOw=;
        b=FJh5akMULZASiOZAiXHrJ603fkUlP40kAOCry+z40U2+3x5LZdhbIFmGGSm21tRbMs
         x+PVK7hllmFUw9i87c8rpT72E+hmjm/WKPcMaQJ8TRLfpiHHKTfH/rtm8ewVhph8YRwb
         BxZBz2qsGB+V+RoMdYLf27lWWSF70fSN2eK27xjyt3RIsFsaycSRCODB4vUm1AslCYAq
         HqCseO0QjQiA4sN+mvZZ9gBW89SSfHkexaddzuUcz7VAqK6d1xAHKSspcLhbA00ojP6G
         6KqYXKaeMmVE5o+d2PlAgKxuFtJnzJXIsxoOit7WtrHGKJHccJS0+KW3CH3KeMH+HvQo
         j2HA==
X-Gm-Message-State: AB4q+uEKHYyxNd3Q8xtECxe0tefgqS4NIscF2UNEYxZZi4Pk05hEhtrH
	lYrTGao9AhRQYlMVFHjx9kT+nnQqevF+9TDp1gkj4VJutzgQqb6CE0ro6444ew3whhx8XFZvm3v
	VXvn5PzHT1sQOm6vo9He36IgGL8hHPt0/qLk3K3U=
X-Gm-Gg: AZFdTZdNbj3stGq31HiSiZem/FbhB/n1icHWBql0HjyXIgOl/ZJYNKOkdhzTu6/4e56
	mWGFQra1ORYTU9g1L5zPDgSMrDW5yvk5ZDNan3xF3GUgbxi2At4kROi5E3QCSrGg5F1TAHe6oKK
	z9x3FjC+rqxOjpl8adxymr4Hz1jXS7peJVUjPZP56aCxDTTnnQfGU/5M6dly/bfR8BGUjuTFrF9
	h+lXnAP6Qzqbg8M2tiHgHBwJpWrVh3A1LTnwQYZzXhznWUHYe/ovIFRnLZGC73TvjY5jPBTrc/N
	X75fCNxX2/XCGuFZpPYRX8Y8lI3f7h1bVxaX5cl9jn5HeQaSUqUfb3MuYrIMZxd3l3NwRGJnluJ
	swt6RY7YbzNghVq3YyGXqitO2Fm4vBR4pjGBzw9hm1lMxaU41Z+wivlQrjU0=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id
 5a478bee46e88-38b278d06afmr32112837eec.8.1798487402466; Mon, 28 Dec 2026
 11:50:02 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Matteo Luconi <matteoluconi621@gmail.com>
Date: Mon, 28 Dec 2026 20:49:48 +0100
X-Gm-Features: Aa3M54q1GPDB2T-rZrg2QIQg_X8PP2iY6uyPbLjdc2gdd_c57xEeceg-UJoy6Vs
Message-ID: <CADK95Nun+bGuU_iUZQqoeUDHhVcFXJXvQScTbYFv1S47NAXsDA@mail.gmail.com>
Subject: [BUG] HID: NuPhy Air75 HE (19f5:6120) keeps disconnecting, fixed by HID_QUIRK_ALWAYS_POLL
To: linux-input@vger.kernel.org
Cc: jikos@kernel.org, bentiss@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The NuPhy Air75 HE wired keyboard (USB ID 19f5:6120, bcdDevice 1.08)
keeps disconnecting and re-enumerating on Linux while it is being
used. Setting HID_QUIRK_ALWAYS_POLL fixes it. Could the quirk be added
for this device?

System
- Distribution: Ubuntu 26.04.1 LTS
- Kernel: 7.0.0-56-generic
- Keyboard plugged directly into a laptop port (usb 1-4, xHCI 0000:00:14.0)
- The same keyboard works normally on a Windows PC

Symptoms
While typing, the keyboard drops off the bus and comes back in about a
second or less, sometimes every 2-4 seconds. Keys pressed at that
moment are lost, and a held key stops repeating. Example from the
kernel log:

  usb 1-4: USB disconnect, device number 71
  usb 1-4: New USB device found, idVendor=19f5, idProduct=6120, bcdDevice= 1.08
  usb 1-4: Product: NuPhy Air75 HE
  usb 1-4: Manufacturer: NuPhy

What I tested
The keyboard exposes three HID interfaces:
- 1.0: keyboard
- 1.1: secondary interface, whose input device only reports ABS_MISC
- 1.2: keyboard / mouse / wireless radio control

- Without anything holding interface 1.1 open: 17 disconnects in under
4 minutes.
- With evtest open on interface 1.0 or 1.2: it still disconnects.
- With evtest open on interface 1.1: no disconnects in about 5 minutes
of typing and holding keys.

This suggests the device resets when interface 1.1 is not being polled.

Fix
Booting with the following parameter solves the problem, without evtest running:

  usbhid.quirks=0x19f5:0x6120:0x0400

So the entry needed would be HID_QUIRK_ALWAYS_POLL for vendor 0x19f5,
product 0x6120.

Possibly related report from another user of the same keyboard:
https://forum.endeavouros.com/t/nuphy-air75-he-keyboard-fn-layers-recognized-as-a-new-device/76956

I can test patches or provide more logs (lsusb -v, usbmon) if useful.

Reported-by: Luca Matteoni <matteoluconi621@gmail.com>

Thanks,
Luca Matteoni
