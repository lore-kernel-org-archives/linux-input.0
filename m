Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147127;
	b=g614e1LRUsabNoVF40YjFMLf3JOaTRhlUbb2SpAopfpUNbdZvvwbEMSIZ+8HF7yFksvj
	 z9rkt1hC2pr6WUSXlZo7SCjB4fkYdRgFPcKHGgWoMZoCvrgBGAONUv4jtZyYRhdiCpXlq
	 b8xf/FRJmlX72LoOdcfRD6mBehXlyrKch6yTDucrHUITFv6jBSxt1Q1NFiHeKkNF+3X/F
	 TmJwccdhkoo3mTeXw/R6vrH762/Xqgh5AJftNL//o4aubveRAr0YJMUrDUBUt66NR8qFb
	 yjmZ8hKC+ft4VpWqrIhpCWPEJPF/MRMI/j1vGNavLXLxW4X0VHcF0KhQKhMq+zMAFVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=kOwwlxdwgFDoQG/+tV/ngG4tuW4WWJtEbQGCsu2geOI=;
	b=ym3Ra+ECPVEEXalmPY8lFyj/n4PDaXA4opyez/Vy0UVkk5ZCArVChehlFkWk+O6fpsot
	 87whwuQlZG13sC0ah54YeuuTcUSk3jkEIimcXifrVdaeU8uAin0SPcG/2dy61gsxF/mBy
	 ElmFqT7eUHXN/cvYf3vrTSRWhikH+zwaCsKDJg2Z0cB13qAHR8PT+IFIgDO1BpoPhoL+I
	 /r7zVNmv/ozdsqKmlFIncYl5IqRjq0JnAZzcsDvrbJ4Y9dYmTcMoeJoC3ORe8l/3HABpW
	 jGphijIRfD57stcCwacgmbZodPR559nvbiIoWiDDWRr5eHrWEXJQjSgIDXdf04nVjKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgdItQTR;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50606606A327
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 07:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50606606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgdItQTR
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5912842eec.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 23:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797147126; x=1797751926; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOwwlxdwgFDoQG/+tV/ngG4tuW4WWJtEbQGCsu2geOI=;
        b=SgdItQTRT8ha9731sVHbfZOD08fyDtfS3WAaI6TrQLGp16qZtcV3HYF8Kf6VSxbCGU
         jOXELTMAIRgzZ7NHi4a/c8AKPnzXEGAnLGKq4JHb2REsbvzsh1hrL9HNZLdyzNR61d5a
         5qTlA4i0GRq6XlZglF4mcUXfxUIBa+43BKrDIhFbRqw+jA4ZcLz5em/Dz7ygQEuqJioU
         qJrOakq9RcaAnMPpUA5RGWmsMSjRGx9zEPPZ4NiCFnamczJ75KOf5HY7Jz3WXQaaqQ5X
         D4MsudluEdHxluQyGk/HLIJTT1v4rOHqpoHl4iDXE59vBAkXSivC8IF/2ZKS3eMd5IqS
         uVmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147126; x=1797751926;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOwwlxdwgFDoQG/+tV/ngG4tuW4WWJtEbQGCsu2geOI=;
        b=BnGozJ8B3jk+4oF+m3+S3CakeV0MaHzSZKdA3tqmX1bLb9EOMRR9bGvbt8voidlh18
         On6dMgrE+p45NC0BjGy96VjDiWFvD8ym48ltl+EEsNLgskCP9AkVdmyD0iULTkAGsl4h
         kPrtMUaHDxI/7H7fF2WtD9jrMTbxh07GTbb7ei1+pUuaFoIJKhMlN5utfIoohsyruQXE
         GUbqEO6xjZ242cj9vvkJsJZ2fckogKNyvszvNmR/EhCdOV6zvjuuFvBqhS2ZhwpP/fIo
         uvTQEnsUSemYf7kieMMrOHZ4akzOgS048g25YN9rEAEHibTznpoDfhZ+E+qiBSNGy/EY
         WeMQ==
X-Forwarded-Encrypted: i=1; AL+hErFKQC8FQIioRz9MuEPhZEEo9CeTUKS2VDJfuYlpiT5zykS0pNEqYBgs67QG5F0ToN42WQsg9/HVsUwYUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfFa350YoQ+5DfkMmDw47xwTGQq2v38BUuQ/nXWbiNJRXoPHm0
	uckRcWYyqU35RNWwLgX+CfgYXDgeFBabDYFFIBNO2KbZcr9rGHXS62pX
X-Gm-Gg: AZFdTZdbqJSLXpq8mw6AKAbDEEdJd20eRTpDMI2Evr7fbT+5aHfqMKanXFIfGIlKxbQ
	K7ZKxEWOBWN/ddmHIObo4x8gmWwwOYeEEguOJwLbNc+7cZKe2rlNX2QiwEF3Nzlid7y93SDxQEk
	eyX1KyqjaJ6IyonKWRaFW2hYYutKWDusSj/ynQA5rcVx8NpNq/YTlaLbUCTdvauWS4d+5ZstB/h
	/kfC7M+4S8mC2aVvPAgnpVDphJqUZT0jyh9D+iulZrw00jLatKPqrtndgYRTTPdvX0BWywgl4F6
	71DBJY4FHxcYaCi47ZNo0+qO1o6835Cot9L1JSEgOutQuxbjY30kfuYjCRuOB9EwjNbjYPwcHSr
	yOgk5+NZ8eLiuC/EXuGuuTcdFGa3t6zLuvIN5cN0w/erULxduvxaLvnqzk7JH26y4mn53MMtns3
	h7GrsCAYdwFhdUmcq3p8XWR2qADtXI61NuhoY4vTMsn6shRoK8MRAmKFwgtc4+H27pQVHaQafp3
	Uko2a26co1yNxatqucV9WAXw0+DHHs4N0PXqTWhte3DjI3YHhNE0zECBrUFiQkPHoVy0dsm/Upo
	jBBs+TDJF7voN8TtyUQ/p0chZj76183rGYUjcl9G1Lsi6oyogo0rxhSZXCx0v0ldGunep/s=
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr3309111eec.25.1797147126262;
        Sat, 12 Dec 2026 23:32:06 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm14978162eec.21.2026.12.12.23.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:32:05 -0800 (PST)
Date: Sat, 12 Dec 2026 23:32:03 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org
Subject: [git pull] Input updates for v7.4-rc6
Message-ID: <ax5J7SOBViuHckrS@google.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

Please pull from:

	git://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git tags/input-for-v7.4-rc6

to receive updates for the input subsystem. You will get:

- A fix for the Synaptics RMI4 driver to check for NULL driver data when
  handling attention reports, preventing crashes if the physical driver
  failed to probe or was unbound

- Fixes for the xen-kbdfront driver to snapshot and bounds-check
  backend-supplied keycodes and check device pointers before use,
  preventing out-of-bounds bitmap reads and NULL pointer dereferences

- A fix for the applespi driver to synchronously disable touchpad
  registration work on removal, preventing use-after-free and devres
  corruption during teardown

- A fix for the Gravis Stinger joystick driver to zero-initialize its
  driver state on connect, preventing heap corruption or wedged packet
  assembly from an uninitialized packet index

- A fix for the cyapa touchpad driver to validate firmware image and
  record sizes during firmware checks, preventing integer underflow and
  out-of-bounds reads on malformed images

- A fix for the raydium_i2c_ts touchscreen driver to validate
  controller-supplied report parameters and propagate init query errors,
  preventing buffer wraps, divide-by-zero, and out-of-bounds reads

- A fix for the stmfts touchscreen driver to check the byte count
  returned by SMBus block reads in its status sysfs attribute,
  preventing unpopulated output and uninitialized stack data leaks

- A fix for the wacom_w8001 serial touchscreen driver to use
  reinit_completion() when issuing commands, avoiding lockdep warnings
  and races with late interrupt responses

- A fix for the matrix_keypad driver to hold the input device mutex
  across suspend and resume and only stop or start active devices,
  avoiding unbalanced IRQ disables and dangling scan work on unbind

- A fix for the axp20x-pek power button driver to skip IRQ management
  during suspend and resume when no input device was registered,
  avoiding manipulating IRQ 0 on Cherry Trail systems

- Fixes for the pinephone-keyboard driver to request its threaded IRQ
  before registering the input device to avoid unhandled interrupts and
  teardown races, and to fix a firmware node reference leak on probe

- A fix for the mt6779-keypad driver to acquire and enable the keypad
  clock before programming MMIO registers during probe, preventing bus
  aborts or dropped writes

- A fix for the goodix touchscreen driver to synchronize the interrupt
  line before restarting the watchdog while starting uploaded firmware,
  fixing bringup on devices such as the GT-912 on Lenovo Tab E7

- A fix for the ili210x touchscreen driver to widen firmware address
  types to u32 so 3-byte addresses reaching 64K are not truncated during
  firmware updates

- Fixes for the sx8654 touchscreen driver to use the proper soft-reset
  register address on SX8650 chips and check SMBus read errors before
  testing the conversion-pending status bit

- A fix for the Amiga mouse driver (amimouse) to invert the active-low
  hardware register bits so mouse button states are reported accurately

- Quirks for the AT keyboard driver (atkbd) to skip deactivation on
  Lenovo IdeaPad Slim 3 (14IWC11, 15IWC11 83WA, 17IWC11), Xiaomi Redmi
  Book Pro 14 2026, and all HONOR laptops so internal keyboards work

- An update to the xpad driver adding support for the 8BitDo Ultimate
  3-mode Controller for Xbox (2.4 GHz mode) so its Share button is
  exposed properly.

Changelog:
---------

Aibing Chen (1):
      Input: ili210x - widen the firmware address types

Andy Taylor (1):
      Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)

Antoni Marzec (1):
      Input: xpad - add 8BitDo Ultimate 3-mode PID 201b

Chris Sutherland (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 17IWC11

Cryolitia PukNgae (1):
      Input: atkbd - skip deactivate for all HONOR laptops

Daniel Palmer (1):
      Input: amimouse - fix the buttons

Eason (1):
      Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026

Fil Dunsky (2):
      Input: sx8654 - use the SX8650 soft-reset register
      Input: sx8654 - check SX8650 status read errors

Guo Zihao (1):
      Input: xen-kbdfront - bound the backend-supplied keycode

Igor Sousa (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)

Lee Jones (11):
      Input: stinger - zero-initialise driver state in stinger_connect()
      Input: axp20x-pek - skip IRQ handling during sleep without input device
      Input: mt6779-keypad - enable keypad clock before programming registers
      Input: pinephone-keyboard - request IRQ before registering input device
      Input: wacom_w8001 - use reinit_completion() in w8001_command()
      Input: cyapa - validate firmware image size in cyapa_pip_check_fw()
      Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
      Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
      Input: matrix_keypad - only stop and start active device across sleep
      Input: applespi - disable touchpad registration work on removal
      Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing

Luca Leonardo Scorcia (1):
      Input: goodix - sync the irq controller while starting firmware

Pooyan Azad (1):
      Input: raydium_i2c_ts - validate report parameters

Wentao Liang (1):
      Input: pinephone-keyboard - fix firmware node reference leak

Diffstat:
--------

 drivers/input/joystick/stinger.c            |  2 +-
 drivers/input/joystick/xpad.c               |  1 +
 drivers/input/keyboard/applespi.c           |  1 +
 drivers/input/keyboard/atkbd.c              | 36 +++++++++++++++++++++--------
 drivers/input/keyboard/matrix_keypad.c      | 10 ++++++--
 drivers/input/keyboard/mt6779-keypad.c      |  8 +++----
 drivers/input/keyboard/pinephone-keyboard.c | 30 ++++++++++++++++--------
 drivers/input/misc/axp20x-pek.c             |  6 +++++
 drivers/input/misc/xen-kbdfront.c           | 19 ++++++++-------
 drivers/input/mouse/amimouse.c              |  7 +++---
 drivers/input/mouse/cyapa_gen5.c            | 31 ++++++++++++++++++-------
 drivers/input/rmi4/rmi_driver.c             |  2 +-
 drivers/input/touchscreen/goodix_fwupload.c | 13 ++++++-----
 drivers/input/touchscreen/ili210x.c         | 17 +++++++-------
 drivers/input/touchscreen/raydium_i2c_ts.c  | 18 +++++++++++++--
 drivers/input/touchscreen/stmfts.c          |  5 +++-
 drivers/input/touchscreen/sx8654.c          | 13 ++++++++---
 drivers/input/touchscreen/wacom_w8001.c     |  2 +-
 18 files changed, 153 insertions(+), 68 deletions(-)

Thanks.


-- 
Dmitry
