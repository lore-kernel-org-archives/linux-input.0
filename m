Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041851;
	b=d/BFwTRfZqwQ0ZpJymPPNKnO0dQN/OfsmMrNuQPM1LB12Tu7L893jxICKna+43vgkS7c
	 48wGBxxu/BiYWTHENQVdFeU88YBMsQCMmOqG/HZE0sUvDe8Ts2x9PGF1XkDBg9E/ApePd
	 Uo8BKFh6x9tMsFumKfWbYXcdFmOQA1Mjz/lY6rZv51B5J12ah2aTsXgwHX0B3RGfU6IsK
	 W46r/HGwPyphwuvahZCKwtlGsoa0IG2L3f/NGAcUps8cANBiBJMXq6XNptZAIrhLJXIZo
	 Q16xLsrFfYaWeQFcZL4xefOooU6lg/QY5WfkKt9hRr7ObsctKlkut/akdjp8/lL/LUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041851;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qRTSo/3PsAKQEyaLUj0HfehY+/j6/btbV+UrCcwHGWA=;
	b=XaE0hLdWddIiP18+Pe734ZK+Zfjfmdim0QW8FUCWbdn3eKbkT0ICeKl3hLBdiVa2celC
	 Lw08oR21BtJqicnMMz3Zn5vbnKHfG5ebMh2CUz8cK+dGfRdaCeg3U2sE9DRRMrUgmfX4h
	 YE2+JToejxFbr+YDmq2Y9nni4BPWL1gFcLlSuffztNykgogGxS+P3G90+Bozw7KD1Ddn+
	 wrHP9G/5kofTvyX/BCAIFmRnaF4G8ceFh2Mqs5BIW93BLtW3EuelL1zEvXSH6z5NRoLrG
	 rcTKVoFS7y5WK5X9K3pdSNVmCyFU62Ge3tYDP+nSWADSkWV/mq3F5RsUOyXwKRZc1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Dkd096tH;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA58D606A31C;
	Mon, 30 Nov 2026 12:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA58D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Dkd096tH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=qR
	TSo/3PsAKQEyaLUj0HfehY+/j6/btbV+UrCcwHGWA=; b=Dkd096tHII+uGHgF+1
	QlZO02M/76Lv+oBNFRDWnyWZ0so8TmGRC3jPIXdA6OlJXB2r3wAHZ4mHd+kVE629
	FUyXgQaqV5YKwWtmuv4LGmx1APzTGXxHiv1c4W61VbwlrOqhYPtyaaRAuDPNNGmW
	u87mLHoz0zJFPaFZrWG6KhMv8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3_6tsbA1rKFBaJA--.42871S2;
	Mon, 30 Nov 2026 20:30:37 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] HID: winwing: select INPUT_FF_MEMLESS
Date: Mon, 30 Nov 2026 20:30:35 +0800
Message-ID: <20261130123035.71529-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PygvCgD3_6tsbA1rKFBaJA--.42871S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFy8GFW7Cw47tFy8urykXwb_yoWkJwb_ua
	yF93WkAr1UCrnF9r1kZr4fZrySga15XFnxCr4qv343Zry7XF1xWas5GFnIq3y7Gay2gFn8
	trWrZw18Zr13XjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiiiS7UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7g1UHWsNbG3lYQAA3J

The WinWing input configuration callback calls
input_ff_create_memless(), but HID_WINWING does not select
INPUT_FF_MEMLESS. Building the driver into the kernel while the
memless force-feedback support is a module leaves an unresolved
input_ff_create_memless reference in vmlinux.

Select INPUT_FF_MEMLESS so its linkage follows the driver that uses
it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 42d020b54edc ("HID: winwing: Enable rumble effects")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/hid/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 2481bc0..5de6ffd 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -1420,6 +1420,7 @@ config HID_WINWING
 	depends on USB_HID
 	depends on NEW_LEDS
 	depends on LEDS_CLASS
+	select INPUT_FF_MEMLESS
 	help
 	  Support for WinWing Orion2 throttle base with the following grips:
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

