Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930211;
	b=XSQRfklMCN51gn1eNVtYadQMX868dizQNGvK8Kw57csReC10UyzlkQPkmsc/fY4z6KIk
	 xKcO6maa2dneZ+f1PlP5UCKcwsR13kzoNlSoJXRVPYnhsFF5HRiHpfvQdCext0DiCcUHD
	 Y3Vvx4kf4V4/LBseetFP1eVh8b3RFN+lnZWaHwuTs2YbxNk9o8YR3PAn6z7DKaCagBAG3
	 oniOWsjRvMjoPDoCxNiVu/4lTlh/RCUXG0OmzIn6GSRKPOU3S8Jseti4hmGeq3B1MmjTx
	 zkpcjpYbIGWS2BoJrB2TnjUoZiQLTeame1zJGevbP57QHO/tALXTpGsFVrPwWjWMKlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Message-ID:
	 To:Cc:Subject;
	bh=RLQCNfWknxW8jUhx1ytthH/pacNkOBUhQK2MysLWVJ0=;
	b=XeZmpSoS8VuqrtdyzDgbIHT3/Ksor7sRuEU+C5++M5ESI2cxmSe4OHPfQwD54V/MMpTQ
	 /5LuYZ1nFSOnwC6eL3L/k1X9/VMO6AfGjmuKrF/jdQX7sfmir/V11HKhIxz2e8h9TW2+Y
	 hANAV5ST8UBDzGcEWlQ6AOJred7anpEgZIj5ZQU0AlCyJEcrQykZPP2MUBRh6lrb8f3iP
	 hvhWDXkqlwGcWapDv61TYZHFcqFB91Tu6G85MJmKsO1lEaBPHWb82z3YdMprQlhx7r+uT
	 2+LuvYJ5vXPUTG8hWntVu/LRn8r91QQpAj7nCDKt79MpbmU+joA6WuLMkjlukHVeBjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aiWpZzkr;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDF2606A325
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDF2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aiWpZzkr
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so1399845e9.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 11:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930210; x=1797535010; darn=vger.kernel.org;
        h=subject:cc:to:message-id:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLQCNfWknxW8jUhx1ytthH/pacNkOBUhQK2MysLWVJ0=;
        b=aiWpZzkrqQVX4on257bLlbSB+V0NH2fAWPQRrVnlpmjriP0E1eVp1roS2dJoK9hf0l
         Po4RdOUWmvcYByTL3sFbhG6yqaPhr03oTj1u9vbBeXWMsd7d2ez2uvuu6K7/+0ToO1c5
         CDgMst8BIJke/4avmE/tBkEB5pos6H1CqbhrMxcJzAH0D2CCxeFsqudTb7K257LltIdY
         eAV1RlkJhXhQvx4+3eZq9ByuuoMQprp5avK7SfYGWhd6gzghVtsOffrYlOuFYUO1x4yX
         vh8OIEplDe/ErW6K4qcuYvQiqXvE7meWA3yODunNTEEElhMMyhxSIGjrAQ5H9g2E/arU
         e9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930210; x=1797535010;
        h=subject:cc:to:message-id:date:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLQCNfWknxW8jUhx1ytthH/pacNkOBUhQK2MysLWVJ0=;
        b=DdWqsafgx5YWF0ETs7AlXRjDMRZGIQGKb0tnrUoQ6sePkTIU2jKbRo4Hv02pmxQiQj
         fCobshShGncJFtTSYaFyPiWtjuUglEqLbrN4ZJG0qqh8P+cpfFrxpDyvwWKm+9mb7Fzk
         dDqXGhU6m76JANENm9reoX2JXreMlacJk0gDI6o+jfkTmA098Yfqgo76QNUoivb0whD9
         HZrnzouleVKKIi9dtzDxj2+ZZQg6ddGY66ni3JY/7X23WHhc5MjsQ64CBCA3vt/ZXNjg
         Jj2GKJWAkMk9FzgseIqoh5vNfXZDTnc+JnDWydRR5TgFWMz9ubAZLhX28zU99uo6VBQf
         b9YA==
X-Gm-Message-State: APuU4Z9NURm9sxlmSdUdZl8ZTnNMK+xZK5z2hKsBteXwI53O+UtTldpE
	iRa1MyuzC/NeZboTO2bpFJS1Z9emXU2wu88karnEyl72zAlAYYPR50x111eSflo7
X-Gm-Gg: AZFdTZdRaWZn1NrrO8jk+/88lXusrD+q6N5pqTKPYapyBqjVRaY3I6oE5f9BLRj8HKt
	1x6Gl6qWhlEDOHo+SABlGSMwpbCrB10cMfS5BxPyW/Xqg88pZBRO7jMkxckSVjyhQf+VAVn/4+O
	yZIQDRWEBL/tozGM+Krff3tvWXOAApd25+17+LRlus/Z4mla/XR0/zgy+pID2rS63twRE44IV1W
	gTgdqFAn2ucGQE66+7cAaYAc1HlHMkLz3LiItYRAnQdD+obeBYHXeSeXkCdCh4z5+uL8k6TcCQz
	kyrQGYKL9Zb3igDdFVTeXdEZJcKCwzBQ48hE37g6dMwTQz8woyEhfb1iLlXb9SpOiOWNe4r94vW
	AOHPzXYp4JYqC4cHYj4PNSPGMF0pVEu7dZutG4Uwb6DzqHcPNqaoNoFa2pqQbN4WpgktiyPnByZ
	HHEXQbh+299Dr41k5IL2R9Le9LbrZRQZArc0svMbegJBTqW2SdqFSw9WlZn9dn7dwnat4Fec8Wk
	7sHMzJepOSVRwtI6TvWO5wSr1RgNuGPweFvtD6lVQZrgNikTtXf/Hmp7vswGET3bc7HHlMnCGPu
	Op2LvpE+trilO5/pIuNEzBBx
X-Received: by 2002:a05:600c:6994:b0:4bc:26ab:abc9 with SMTP id 5b1f17b1804b1-4bc27a12ee3mr5372995e9.19.1796930209565;
        Thu, 10 Dec 2026 11:16:49 -0800 (PST)
Received: from localhost ([2a0c:5a85:5302:f00:2ddb:3943:d3f6:af13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc282480b5sm3751575e9.6.2026.12.10.11.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:16:49 -0800 (PST)
From: mqf080@gmail.com
Date: Thu, 10 Dec 2026 20:16:48 +0100
Message-ID: <f8889b684bd17ba939427d1b83861850@gmail.com>
To: linux-input@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org, mqf080@gmail.com
Subject: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after s2idle
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Summary
-------
On the MECHREVO Yilong15Pro Series (GM5HG7A), the internal PS/2 keyboard
is dead after roughly 60% of s2idle resumes (10 of the 16 complete
cycles in the retained journal).

After a failed resume the 8042 KBD port still accepts writes, but nothing
is ever received back: no ACK, no NAK, no scancode.  atkbd's resume
reconnect therefore cannot work, and its commands are discarded silently
because atkbd_connect()/atkbd_reconnect() ignore atkbd_activate()'s
return value and report success.

Re-initialising the controller restores the keyboard within about a
second: the next byte written is ACKed and atkbd re-binds to the new
serio port.  So the keyboard hardware is fine; the path between the
controller and the keyboard is down after S0ix, and the kernel never
restores it, because i8042_pm_resume() does nothing when
pm_resume_via_firmware() is false.

Machine
-------
    DMI: MECHREVO / Yilong15Pro Series GM5HG7A
    BIOS: N.1.09MRO19 (11/19/2024), chassis type 10 (Notebook)
    CPU: AMD Ryzen 7 8845H (Radeon 780M)
    Kernel: 7.3.7-arch1-1 (Arch/EndeavourOS), mem_sleep = s2idle
    Keyboard: AT Translated Set 2 keyboard on isa0060, IRQ 1
    Touchpad: UNIW0001:00 093A:0255 (I2C) - unaffected

Reproduces on a completely stock command line, with no i8042.* or
atkbd.* parameters (2 of 2 such cycles).  Nothing in
/sys/power/suspend_stats reports a failure; the resume "succeeds".

Evidence - the dead window
--------------------------
i8042.debug=1 i8042.unmask_kbd_data=1, one 92 s suspend:

    f6 -> i8042 (kbd-data)        atkbd_cleanup, just before the sleep
    fa <- i8042 (interrupt, 0, 1) last byte ever received
    [ sleep; 92 s wall clock, invisible in dmesg timestamps ]
    ff -> i8042 (kbd-data)        first command after wake
    f5 ->   ed ->   f3 ->   f4 -> all unanswered
    atkbd serio0: keyboard reset failed on isa0060/serio0
    atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
    atkbd serio0: Failed to enable keyboard on isa0060/serio0

Seven writes, zero received bytes.  Retrying the reconnect at +3, +6, +9
and +12 s produces the same silence, so the port does not recover by
itself.  Every command is a single silent timeout (200 ms; 1000 ms for
0xFF), matching ps2_do_sendbyte()'s retry-on-NAK-only loop.

Evidence - the recovery
-----------------------
Unbinding and rebinding the i8042 platform driver at +7 s:

    60 -> i8042 (command) 64 -> i8042 (parameter)
    60 -> i8042 (command) 65 -> i8042 (parameter)
    aa -> i8042 (command) 55 <- i8042 (return)  self-test OK
    serio: i8042 KBD port at 0x60,0x64 irq 1
    fa <- i8042 (interrupt, 0, 1)               <-- ACK
    ff -> fa <-  f5 -> fa <-  ed -> fa <-  f3 -> fa <-  f4 -> fa <-
    input: AT Translated Set 2 keyboard as .../serio1/input18

Everything is ACKed immediately after the controller is re-initialised.
(The re-registered port takes the next serio number; the input node
stays the same, so userspace sees no device change.)

Why the kernel does not recover by itself
-----------------------------------------
1. i8042_pm_suspend()/i8042_pm_resume() deliberately do nothing when
   pm_suspend_via_firmware() is false, i.e. for s2idle.  Whatever the
   firmware left in the controller stays.
2. atkbd_reconnect() ignores atkbd_activate()'s -1 and returns 0, and
   atkbd_connect() does the same, so serio sees a successful reconnect
   and never re-probes.
3. Even if reconnect returned an error, serio_reconnect_port() would
   immediately call serio_disconnect_port() + serio_find_driver(), i.e.
   a fresh atkbd_connect() inside the same broken window.

Proposed fix
------------
Restore the KBD port after s2idle resume - re-write CTR (or run the
controller resume path) - either unconditionally for s2idle, gated on a
"port does not respond" probe, or behind a DMI quirk for this machine.
That is exactly what unbinding/rebinding i8042 does by hand today.

I am happy to test patches, including DMI-quirked variants, and to
provide full traces.

Verified userspace workaround
-----------------------------
A systemd-sleep hook that, after detecting the failed handshake:
  a) retries an in-place reconnect once (works when the port is alive
     and atkbd merely raced the resume), then
  b) unbinds/binds the i8042 platform driver.
Recovery takes ~5-7 s from wake, with no reboot; verified in KDE Plasma
on Wayland over several cycles, including two where the firmware left
the port disabled.

Related observations
--------------------
* The realtime clock and CLOCK_BOOTTIME are not restored on s2idle
  resume on this machine either: a 92 s sleep leaves the clock 92 s
  behind until userspace corrects it.  Probably a separate bug, but it
  makes dmesg timestamps look compressed across suspend.
* This model is already in the amd/pmc spurious_8042 list (commit
  e5f0a698b34e, v6.17) for spurious IRQ1 wakeups; a "Interrupt 1,
  without any data" line appears at every suspend transition here.

Thanks,
Qingfei Meng
