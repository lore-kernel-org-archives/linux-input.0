Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798738545;
	b=0nKl+gxqC1+fSVCjv4JKN1dXR3x9yTenrBUS2+2nAyWSPfd9onjYVg4zKUQzpviHepR3
	 KXVku16Pu81NRzwUh29UxcOd505jVqqkFjl4tK87t55mVZzoGxByJaTU7s4JU6qxpkuK3
	 cNjrRUakVHwJZAhc/7yRM5IlUrKs3PjLkRE3PFeLDKcKdJORds580ykrWttYAsGVCIrx/
	 XK7UX18Q5RwtRcd7LvqTf9OIRn8p40QHp6INEMOfFhVhgpoUhHZuXKsqHRja4+5I+dQxj
	 TqWumVENKUjVrcH7aOQjOFcNjjejv1hqctJj7iHPItGXTb/TBJiWpuHAelAQub3qR2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=zyrUJWU6yoy/3CkLsr0cPNcQd1UH9lqhQObXQgYSwWU=;
	b=XQ8IEL3R21g51sIEA78g+0ZfEoaboS8OtTzI0wXnWtpQOETWQSqy6T0KzWffZlsQFlHT
	 DBJ06SEwG+sep8rFvwf+mjRVqSrwCgfXF5xYTQ9Go+SNn0M1q/p/QE7BPw+xF0s/CBpb0
	 1pZ9cMUwTMpkuXRujdjzKDmvM/zkH/lJGsAWQBDGx66AchATYCsYI2qdF8khxEj0fKLqc
	 mTeXpUBSb2bSiUelVG/KwJNwUPz04E0J5vNKc5m5KkZ39a2b9ZN3/JkBA0Sv7rmbwydxe
	 uDkEPUpXVpf7XJ9om+GswIuy4Fe+QNmwQkXsq9gf/91v83WwbmlT5s+sfUwS2UmrsrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRJ3hjjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3396F606A684
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 17:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3396F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRJ3hjjM
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f151f8c807so5094947f8f.3
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 09:35:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798738543; cv=none;
        d=google.com; s=arc-20260327;
        b=hVfKcWwuUyNFqrFi3PvvEadxkqNSr4CZTVZ2djdBWxpJQaHaxLvXhCBeKFgMiTbIIF
         uBk6KlKR13s+V0AW4YMjJhtG4AmehK0FZv3fw7BYlYhOkUuA97/Kt+94auLt4kZV7LW+
         pymtDQJGmXHYBiFskdK7tNsTcKQfewybGXOZLM9hMuk9RS6uF8HMHr8F29K92fb9PN0o
         DOJzgREoeFFpZHZRyXuxvHrJRkkIwO0TP029eXyhxfcfOkfFgvh8ZEJsroJ6jGzHAJMj
         fMPDwRsEmLHXsXkJVPY9kvX0Qb4t7+Hmg64znpscYIJJaYsFGF2I0sDR0cFvq9jVDUQK
         kVyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zyrUJWU6yoy/3CkLsr0cPNcQd1UH9lqhQObXQgYSwWU=;
        fh=w33jsWiRt4A78Qvl3RTN+Zay2uUZTj/TaGZ71M9wQU0=;
        b=LOFlms2MWx+QqpuaquThfmYgJlCw6NnxO9gvqaclBx4Nj1wFOMNkeWI8ZH57kPTIpw
         wqqexVeVV+XZ9voPvZQJLfoYbIg/CmeFSjPxQpPFWqgRRnRLVZtOE5sGg3KYEAkzghth
         Ia+apVbixI7dJGklTKq6gAqHbmbpdQZNzFnkMcSK1ynkYYkXWWbt+AbWVNdHZrf1OJ6w
         EXOs5L8lQd6EZf38TZGjIBWU8h7ZKOC6qaKKzv64iwJ+r36tjtRiYB8ef9tY4cA/FAfH
         gU5pQJNTI4CEF0EGgd5pW5haam4xEi5e2sShe+AxJtkPBoYBQY76qoZHF2fK2nfwsDKw
         SkcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738543; x=1799343343; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyrUJWU6yoy/3CkLsr0cPNcQd1UH9lqhQObXQgYSwWU=;
        b=HRJ3hjjMUyANkxk6FAAMSMrIGwAHIepap+8buBi9WU0vPAxDxo8FuztjPH+lRaVFrH
         0sj2uOnhJWVRJfZr5aHne4jYEOf5Ogrygg4D3yRD+rZDJcPsQ/HFoUpvLNtKLKlhfRgk
         6ZHQwLJskmZLTwVF/e/WTyGHep81cs42F3/VXE2X0Gosctw8TNjhMrtwtfHkVV8/FQWO
         9NMbkByJNGmaqqzUqauANOqysDiwJGBbRDGdLhuC8aRtGICZ5Uit9cxbXIrGAqBo5cXs
         6lKvsgjNP+nMYyXm+uVUohbUqWdp4+nMGUijUSVwR8lvFnwIvFyawe7NVM4tMDJYxoes
         3Z6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738543; x=1799343343;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zyrUJWU6yoy/3CkLsr0cPNcQd1UH9lqhQObXQgYSwWU=;
        b=bHBeQH7TT3jN/bT0zcDF4knDOTdxXKa+cau8RPeJ5x31q5/OUu+0WSWPjmUIrRAQGU
         LSHDq1MmwmFK+P3hK5s26I04ZwCf+uFVqZoh2QPvAuLRYSDFpBcjr7yLRyR9Jt8pddxe
         akaBT8D7ee511DBofGvp/++lJOP35Ee78xoOxIS46ro/Q0e+10XfTnQNo/k8Y76Jaj6Q
         icyxHciuywwY6SlR7S9IsXbj946D60l2Fjnfxx9nLXvD3qoPOxpb6uKjUlwuwDYnvfgO
         ILyq5Fjr3DaSSYPhnHdy+AxEJIPNDG0YXcoxBbRxClrHXElujHjSsQmfWF1jywjAt0Dl
         TIgg==
X-Gm-Message-State: AB4q+uFjVzegrCn9DWwm8Yhsdhavo+cgHzWZXCtzwBUzvQqgkvZCVG+s
	xVGG4EUOsgX4LJrQO0PaMx8Tg3+30ObGgWqi2XLfwaR5cXNldzesYjNo+UhjkRbSHNvqFEI6aYY
	WM+dwl68Blq58ayIDp/nFzOG9aaQlMEA=
X-Gm-Gg: AZFdTZefkqLt5R6mnpW55oIPEMhrMSGclcPPOWX+jJVHSF7p2tq9g2FkL2epScklQyp
	SCKIhrHI3K0UmkdKg0kPoMXsDDPS8MSJz0nSadGxBRetXParXnT6aojAGNYEnlv7gjZdepQAqs8
	SBtyCV1ZfxPoeEh6bololHAopE0iusMrdIWVw7lC6FGXXuqnmPCH5EPWPxFYRdCY12eMbOi9RVN
	GR084WeVfb8+3TSAmIS3kFCv8Y3WaGPhBDNNdVrtjm6YSiBHV5TRaCRHDLbBFpT5XCSJTd72lp+
	GtErEPUJ2g9sAbHEXUOLCqp8pnOT4OvRwB2PYJn5Ox8jsqlpkO4fHgdgTfAg5fseodogsXUdrVl
	THZZbeejeqghsWzDjr55jSq1bWT84CWbYtp8XybNrZeMs06aljRn/PDYVh5vJdlJw/3J4cfZFke
	PKZU1ZA/QY9FdPKZP7JpmlDvbpSAX00lO5xmPj+rTkiIH/5ImH/NJnTv6Rv1JDOPk8nYWKxk4=
X-Received: by 2002:a05:6000:2403:b0:4f1:5df5:4801 with SMTP id
 ffacd0b85a97d-4f15df54a37mr27953469f8f.17.1798738543524; Thu, 31 Dec 2026
 09:35:43 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andreas Schmidl <andreas.schmidl@gmail.com>
Date: Thu, 31 Dec 2026 18:35:31 +0100
X-Gm-Features: Aa3M54q8mtCSx6M6uzAvE3B915CCcGGOIzTtCVMn3undllT-Oggl_wOXfIJ1ilk
Message-ID: <CAAT_rgJU+iV3nDWx1gnwXTJmeD7s_Sg+yeD35D6ifpnPQPO-Dg@mail.gmail.com>
Subject: [RESEND] HID: lenovo: ThinkPad X13 Detachable keyboard (17ef:62af):
 TrackPoint not marked as pointing stick
To: Derek John Clark <derekjohn.clark@gmail.com>, mpearson-lenovo@squebb.ca, jikos@kernel.org, 
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

resending as plain text, the mailing lists rejected my first mail
because of an HTML part. Sorry for the duplicate.

on the ThinkPad X13 Detachable Gen 1, the TrackPoint of the detachable
keyboard (USB ID 17ef:62af) is reported as a regular mouse. Because of
that, scrolling with the middle button held down does not work. A
plain middle click does work.

System: Ubuntu 26.04.1, kernel 7.0, GNOME on Wayland, libinput 1.31.1

udev properties of the two mouse nodes of the keyboard (USB interfaces
01 and 03, both named "Darfon ThinkPad X13 Detachable Gen 1 Mouse"):

ID_INPUT=1
ID_INPUT_MOUSE=1
ID_BUS=usb
ID_VENDOR_ID=17ef
ID_MODEL_ID=62af

ID_INPUT_POINTINGSTICK is missing. libinput enables on-button
scrolling by default for devices that have either
INPUT_PROP_POINTING_STICK or this udev property.

The following udev rule fixes it for me. After reattaching the
keyboard, middle button scrolling works and a short press is still a
middle click:

SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_VENDOR_ID}=="17ef",
ENV{ID_MODEL_ID}=="62af", ENV{ID_INPUT_MOUSE}=="1",
ENV{ID_INPUT_POINTINGSTICK}="1"

Note that the rule tags both mouse nodes. I did not check which of the
two carries the TrackPoint events.

My kernel does not have the hid-lenovo support for this keyboard yet,
and I have not tested a newer one. From reading the code in 7.4 and
current mainline, I do not expect a difference:
lenovo_input_configured() sets INPUT_PROP_POINTER and
INPUT_PROP_POINTING_STICK for the TPKBD, CUSBKBD, CBTKBD, TPIIUSBKBD
and TPIIBTKBD devices only. For USB_DEVICE_ID_LENOVO_X13_TAB it only
declares KEY_PERFORMANCE. The X12 and X1 Tablet keyboards are not
covered there either, so they may be affected as well, but I do not
have that hardware.

Would it make sense to set the pointing stick property for the X13
keyboard, too? I am happy to provide more information, such as the HID
report descriptors or evtest output.

Thanks,
Andreas
