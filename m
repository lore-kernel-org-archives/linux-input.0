Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112954;
	b=lWCRhHYo9iW+O72f7WR4eOTLRucjvq4dQQogN2MLDdRX5/ZHQwBvsQIqZ7ZWmlPNk3KJ
	 X6Ggr/Y5O1BPh/acIu/YDmqkXaWEFn+UM3BE2/TnMtQT6jyuHzjL5vdPjv6/Qe/GSu5aG
	 Q7FcoHfaqLK9zpHMkkygSGZ8cA1Rw6v4F03t2lHYCzO2kcvBrse+cB/7DRROWbTIyFilG
	 9QKiVtVgtBnT3BOJ9uU5MtR7KTNBCCkIv5rsTqsH0hcqW3dkzmObAULU3N9zTjdxjLlXr
	 j7zzG/Hgbs+PvJ7SaX9uNZXdH1Mmqwi0LgO+dhvK9TFWfQguVcFoWGjGdcUov2B2HoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
	b=RxFlS2KYFVxQH3OtDUZJRLmPdSlojWRpEDV5okmSrd97nxk27gRZirMHTigCJnxPGOSH
	 OP+A4wyR5JAJ4S56cnR/7/oAEedUNgR1rNI7bda2c2N8lyaIio6QPWkPih/TPBG4ARB4p
	 e+UETZ2PmaWN+SmAgAa1FH7rCZKD96/pH6hhXFUbcuoUNkQlPCFLxosQCefKmL/sOz+Vi
	 8rBG2wt1qsKp21LScQTwfsSTt2lpEFacv+Ut/5uFiwIyHGbjD5CNId7J1EgEqJI24fng8
	 Qu/AtxEGwnF8j8/bdQqQrdk2656SfyhBeeeq7NYygzzaheUvkE4IJOd8s5DQPxP4F3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHSn6nwZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F73606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F73606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHSn6nwZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so1095965e9.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112952; x=1797717752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
        b=yHSn6nwZTH8rHT+HRn6W97HuooHme51krBOcb0dB9rkOn61QFmRULmrE7PgmdhYIlj
         vIupU8SEH7r2c6RLdP39iEHei5ryoIe3sfwAtEkMHa5Jv/N+4z2+kcmQhfv35fwogoIn
         ubVEnGYF2jrdP1uGGvz3BVcXfMomNsIxvMPkg/cryzYYiPdYkcfiYuxYDGIlGTeZwqVH
         DGZ7p7gLFGTkU1HshZGq4GdEfxbDhti99VMOiP7yR2ruQGnpNPGUxiLsxiSpXWV+eUuS
         T1T/9Sg3p6HRh7Px5sXn25BZ1JN10jQQ49xMefJJidLQtAfIvcffv64M0287ASrHtgJj
         u/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112952; x=1797717752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
        b=GAuZ1AFjb7LOc7iVygSXpi6g4Eg/paW1dZgklzcgWRdXQlp8AOj2jlGpUfRwk1Lxqb
         dptXZyL7V4XSlI/A2Eh9sQq7wdPmO86Crod13sOXYk2CGsCAGaR1SoEgZZzVHA/+EFbt
         0CyNy2YK3JLxdHBhDUd95pzPH7OBdHKTNq38xSYeCnJ8T8XrD67Hh4M+xhqSUAHks1vS
         Zgezmu+/yKlFtfIHCy3h/JEMGH7Qgpj1M4lm4jdAqAlBY0ZUYDgmHjJ+TK8d47cKqpsD
         Uv1rwsttJf2VP1ED6fRWMmJCX6N05b9vwzYJW3C5CPAW/ir/qsyfRJTFq8T9iEvJOHRR
         QFkw==
X-Forwarded-Encrypted: i=1; AL+hErGGmuQ6zhFYa/ED/ew5HctCraprL+1RmL+jntPwP2U7/hJuYGRbkXFIYf8ummJrgOQVIEjldmBLkDHfjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgtfRXA9mA+bNIgmDAcdoczCdEa78dfwTT7Ifm1FiOW0R3vaAO
	Wyc3mzdVUM7bwE0c4x7+N2hqC5CogSgzCPB/pCfxBxd0x/kaWH/b5bTK
X-Gm-Gg: AZFdTZcnLg1pTImIxmM+u0AVKjh5BDWPmro2CXL/QB0Is+kDQErzzamH5YH+borma+8
	2Px9QjsHkTCMS8GTb2BfgbFF/9RIHXzp1H20qK5m7l7JH1WmPX7X2imDczZ94XGnCJx8Edrcimw
	wvMktTaK975Phtfe/FH/sfxdMi+2cCmAacQr1IBwRm3UpVW+WgXRBZkVOJzJYhaWzHqJGYffApQ
	Rm49A3ikjKgBpbtSKYqxTuEJ4/8h0q0mQq83b8PcrNHnrCXjb6fTaWUO6z6XEBxaV2NlaqI84+q
	h3Tju8kaFGWqwxHRs+9JVojKC3Uzavwi2xPSSYOG11EHSismFJCi/0shTnpxwoqpCwroi2wxCsx
	Bw67vKGFzb5BeH1lvIfx+oN4kiJ30rUtlPrL5Cl5fGKowsEPhIztbwAohCxqF7jaKN2TIkyCpBJ
	ahJG0EMLrVCyixRvu+wgFdgrqgFIoYY/dm07kBJvMdg3uiVqu8gvhjpmjPWuLQFAwHw2gp9N4v1
	tiVypnfj7P77TvU2uuwFF/i3TQ/II3kjFKctPNOOHw0TruR50DybrxC4rSFCu3gYXbGc5zcckU2
	cBFWh9sGw+bSjXr2IlbW3jyM9EWJIqMNp52BZpPUAb3nIQtz2Q==
X-Received: by 2002:a05:6000:4b0d:b0:4af:e519:cce5 with SMTP id ffacd0b85a97d-4e4b198db79mr6706901f8f.3.1797112952204;
        Sat, 12 Dec 2026 14:02:32 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:31 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>,
	Maarten Brock <Maarten.Brock@sttls.nl>
Subject: [PATCH v5 00/16] HID: ft260: add UART and GPIO support, plus I2C fixes
Date: Sun, 13 Dec 2026 00:02:06 +0200
Message-ID: <20261212220222.26874-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Mainline supports only the FT260's I2C bridge. This series adds the
UART/TTY interface and GPIO on top of it, and carries the I2C fixes
made alongside them [1].

Patch 1 is Christina Quast's v4 serial driver, ported to the current
I2C code. Patch 2 holds the fixes it needed on hardware and the fixes
for the review findings in the patch 1 code. As agreed with Jiri, the
series keeps the order in which the code was developed, and each patch
keeps its own author. So the UART work is split: patches 7 and 8 add
flow control and the modem pins after the GPIO and I2C patches.

The v1, v2, v3 and v4 threads:
https://lore.kernel.org/linux-input/20260822213941.98882-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261030223637.86907-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261114230800.1344401-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261117200423.19561-1-michael.zaidman@gmail.com/T/#t

Changes in v5:

After the review of Linus Walleij [3], v5 drops the four sysfs files
of patch 3 that selected the pin functions: gpio2_func, gpioa_func,
gpiog_func and uart_dcd_ri. The gpiochip enables GPIO2, GPIOA and
GPIOG only when the chip reports them as GPIO at probe.

All 6 issues that Sashiko reported on v4 are fixed. The v5 note of
each patch lists its changes. In short:

Patch 1:
The two I2C log changes are left out of this patch. Jiri Slaby
suggested a separate patch: patch 6 makes the pr_info() change, and
the hid_err() stays.

Patch 2:
Fixes for the issues reported by Sashiko on this patch, all in code
that comes from patch 1:
- TTY_DRIVER_RESET_SAVED_TERMIOS set, so a replugged chip starts at
  9600 8N1.
- xmit_fifo_lock taken with spin_lock_irqsave() at all sites, and
  write_room() and chars_in_buffer() read the FIFO under it.
- ft260_uart_install() calls tty_port_install(), and the port is
  added just before the tty is registered.

Changes suggested by Jiri Slaby in his review of patch 1:
- Sorted and direct includes.
- port.xmit_fifo in place of an own kfifo.
- An XArray in place of the sorted port list. When all tty indexes
  are in use, the probe fails with -EBUSY in place of -ENOSPC.

Patch 3:
Fix for the issue reported by Sashiko:
- No dev->gpio cache.

ft260_gpio_set() uses BIT(offset), as Maarten Brock reported for
ft260_gpio_output_cfg() in patch 8.

Patch 6:
Takes the pr_info() change from patch 1. The transport error keeps
hid_err(), with the text "failed with %d". The subject names the
transfer trace too.

Patch 8:
ft260_gpio_output_cfg() uses BIT(offset) (reported by Maarten Brock).
TIOCMSET reads the FT260_GPIO report, because patch 3 has no
dev->gpio cache (issue reported by Sashiko on patch 3).

Patch 9:
gpio2_func, gpioa_func, gpiog_func and uart_dcd_ri are not in its
attribute groups, because patch 3 no longer adds them. The other
changes are in the context lines.

Patch 11:
Fix for the issue reported by Sashiko:
- The reset work waits for the running probes of the chip before it
  unbinds the interfaces, and a probe that starts while a reset is
  pending fails with -ENODEV.

Patch 15:
Takes chip->gpio_lock around the FT260_GPIO read and write (issue
reported by Sashiko on patch 3).

Patch 16:
The spin_lock_irqsave() pairs and the tty_port_tty_get() and
tty_kref_put() pairs use guards too (suggested by Jiri Slaby).

Patches 4 and 13 change only in the context lines that patches 2 and
3 changed. Patches 5, 7, 10, 12 and 14 are unchanged from v4.

Testing:

The kernel is built from hid/for-next 720806515cb6 with KASAN,
PROVE_LOCKING and DEBUG_ATOMIC_SLEEP. The driver is built as a module
from the last patch.

The pytest suite [2] passed: 189 tests passed and 55 were skipped,
with no KASAN or lockdep report. 26 of the skipped tests need fault
injection; they passed with a test-only build of the driver that adds
it.

For the TN_189 workaround, a HW setup that resets the FT260 chip by
its RESETN pin ran 14,601 cycles. 180 of them hit the endpoint STALL.
178 recovered with one USB reset, and 2 with two (details in patch
11). The run used the driver before the four sysfs files were
dropped; the drop does not touch the TN_189 code.

Every patch builds with W=1 without warnings. checkpatch --strict
reports no errors. It warns once, in patch 15, for a quoted kernel log
line.

[1] https://github.com/MichaelZaidman/hid-ft260
[2] https://github.com/MichaelZaidman/hid-ft260/tree/main/tests
[3] https://lore.kernel.org/all/CAD++jLm3C1VZU5OSQ8OV03B-L=f=MjMnH5Sr9DF00cZ-jXKuGQ@mail.gmail.com/

Christina Quast (1):
  HID: ft260: add serial driver

Michael Zaidman (15):
  HID: ft260: uart: fix serial driver
  HID: ft260: add GPIO support
  HID: ft260: i2c: reduce driver module loading time
  HID: ft260: fix sysfs store failure notice for big numbers
  HID: ft260: i2c: reduce bus errors and transfer traces print severity
  HID: ft260: uart: enable flow control
  HID: ft260: uart: add modem pins control via ioctl
  HID: ft260: group sysfs attrs per HID interface
  HID: ft260: i2c: fix large write transaction failure
  HID: ft260: workaround for TN_189 errata endpoint STALL after
    enumeration
  HID: ft260: i2c: abort in-flight transfers with STOP before reset
  HID: ft260: i2c: reject an I2C clock outside the supported range
  HID: ft260: i2c: fix i2c_reset sysfs store return value
  HID: ft260: i2c: recover a bus held by a slave
  HID: ft260: use lock guards

 drivers/hid/Kconfig     |   10 +-
 drivers/hid/hid-ft260.c | 2621 ++++++++++++++++++++++++++++++++++-----
 2 files changed, 2332 insertions(+), 299 deletions(-)


base-commit: 720806515cb6921ab05caaa6f470f7054b56385e
-- 
2.43.0

