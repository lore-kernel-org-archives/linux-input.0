Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578396;
	b=EmuuDZJplIf4id+2WPxuSYU3C138m19yr+bNaqjoqZ+tf1JAYuZyEtz23He7rYXsmu0D
	 dxxOKNeu1AfwmzNUu4SLK5t0ZXovFwgY2LyfDLcbHNIqmeGyC76dP+P6wEs80g/+46+vq
	 aru3+7Y4R+m7LRFPif6kkvhf24Z36eiw72KmN+aA7eQ2egLKe02stW0UKd4KLw1BTILmf
	 4amA9tgU8l6Qpe3nx46uNkxBCiLBmzqXO0CslZ55Ubl54U0g285icKXb+wK1ZAjl8wx+E
	 ApEbVwE2cGtXg3h3Q9UbPeuqBfdDtOM5onbQ3GCOzhuHNejsT5rHttcxC/T6CW6X9Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
	b=2W+iVqaAS6GgO+T4SGAC1xKQpvzOSTUc24WGmUPWl9nxeiB6jn2FD4kpFMo+ITc4MYuT
	 irrPi5vRiVsYFSGGmanTHVs93ztNE+c7AzDatzk/aytdQQKs/d/9zVt++yJh/EPmaqLRZ
	 19rs1rJHhoCrcRf/V2rRc4uo8XdMvWkVbR6njF/MFHVUy6tMz8f8pqxhegVGNkyf9lyPb
	 A2XT0hKXzUmkg5LtCzDtkI0NvnxHzOibMxD2vgQ/qhyoyrGcqja62vdBojzNL2JS9VVjL
	 p65TQEMQXstN2Dul4gSGhfngAFg2Frouaqz2nEcNabEnoLt1ZyJ33spZ+d6tSsZ28lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nZ+8xF3G;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD55606A32E
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 07:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD55606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nZ+8xF3G
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so917251a91.0
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 23:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1797578395; x=1798183195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
        b=nZ+8xF3GhJ7ryf98t0wXCDTINbGJW021MNO6Hw8fSyIULL8tauygC40SOZs+UQ+tML
         0zgCbW+GBHUtYDY79USTB9VS9KEUkEfFUNyo2+gfd8bAAHgThaq62gXwhbuliTJRhzVf
         x5dAd8sVP+2QNqcZ0zzgNTE5EsUDtKuZQeA0pFLhAoFqWUcQw8CXwSJkD98/IesUYebJ
         T3aati1r3NGMS5ESALyiso3caBKZUsvfYMMew/6ZwF+uQxtNLQXGOII2GnAxDAUNFv3I
         vhyiDC/ivXsGNCnYyF2qBZuPeKiqTBnAu2YT93nWqFhUVYadgbKd9cENFfrYOh/L2YVo
         ai5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578395; x=1798183195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
        b=ZeXWxZmqbxpqACpnJljDwNs54PPtCqgMSvL0MA2YxNFp47Fmtrq3ng+18TGM76yHvi
         fzDhnLNpqh2chC+cD7EfivJz5/MAgv6YVqhPzmgNJvGZSKqa39ofKQfHvxvzZg0kxtsZ
         qQvWrxrjbE0brcH/mtSNZlFpBGTpbqc8H1By1yUPZxN9FzBYVLpnzuYQIIscM6FvyFpC
         qSH8JEQcjkWarlDLSbaviYgLnBmIZ8QH3IjNsWnlR/LGqEI8ByBsYzqFqMw76/COh+Mj
         h4KXGyfILJZqY2HG1RVUAxfbSGC7eCwHsNCupmcTmkhfFD+bczT4hoDc6hP1g0e2dfSW
         gu/w==
X-Gm-Message-State: AB4q+uFjyZ+skRF/q7dsO9B8ygFKylUYET8YNDFIvI/yx1MuhhRux0+Q
	YFs3+7tQq2lGIpIfO10RhOlpVA/EknK7brBFYvKatfuwYcgsjmOoQhYMjT4ivjopxSml58nPPDj
	+AELoYC8=
X-Gm-Gg: AZFdTZfqXDEM6/7Pgpzd8mkPhpHtKKgnq2fAHbz7D0uApn0sFb1Tv4x52KDNxQXHZ+E
	JWh/RyN+XePF9O+AORH5aK9lspYhezOitEt4YmmCzCN7DhtbNubhGy2mk+LtyHXdQxl3+5oPS+C
	HxOodRaHYpsOFcYcNqFcJ7P0Nx5Pm9jGAx0dLmH8Bg5P1gX4kBebkIABvL/j3ZShHwCEDiuEmWz
	k3xcsT9w/SZ0RRMLXXm80DmwZIGb2o+G7VszKDqe9SePLJ4ZFxyta0ikrUYF33b0dV49GR6hvUO
	WrBBvAhOmMo53eNR5x+qYqALUXolRHXyYNQd6pN79ga5V9AKFKy7mDnRGe7J2pgUE769n0s/mxS
	uTM8Ao1ucf9YggpUOxfXXG0rOQytV1KhH21We7mcol4OZ4RxDaQT2FnP8aMU+MM1AvYAqypyVnf
	nJEJaH5nqWyjq0PDccEdvaDzRa1BjAu+9Xp7C4yU2mWXAnl8RdmtqSXqFsvXZlc4ZixxZszFSHz
	XH5SJMdgdOPN9uWsbGpydXnyXpRkTpIiU4kZ0CGATx70yTxnzAu7KX1SKzK2QqZcKl4ga0gPWNZ
	3UwXU3yfaqPl0FwZuejS0ifQkb8RKiJO/cgCJrQxPo5lTgUYoGo7/+kG/t2esaF7363HXO1DFlN
	rPeTUlgtwa8qpMpeXmdokLQ==
X-Received: by 2002:a17:90b:58ed:b0:3b9:4abb:b3de with SMTP id 98e67ed59e1d1-3b9701a33e4mr3601869a91.42.1797578395159;
        Thu, 17 Dec 2026 23:19:55 -0800 (PST)
Received: from DGP100608209-01.huaqin.com ([103.117.77.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm1105124a91.2.2026.12.17.23.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:19:54 -0800 (PST)
From: Cai Chen <chencai5@huaqin.corp-partner.google.com>
To: linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <benjamin.tissoires@redhat.com>,
	stable@vger.kernel.org,
	Cai Chen <chencai5@huaqin.corp-partner.google.com>
Subject: [PATCH] HID: core: Initialize hid->inputs in hid_allocate_device()
Date: Fri, 18 Dec 2026 15:19:42 +0800
Message-ID: <20261218071942.3782604-1-chencai5@huaqin.corp-partner.google.com>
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

The hid->inputs list head is currently only initialized in
hidinput_connect(), which runs from hid_hw_start().  However, a
transport driver may call the HID driver's ->reset callback before
that: i2c-hid treats a zero-length input report as a completed
(device-initiated) reset and calls hid->driver->reset() from its
interrupt thread at any time.

If such an interrupt arrives while the driver's probe is still running
(i.e. before hid_hw_start()), and the driver's ->reset callback walks
hid->inputs (hid-multitouch does so through mt_release_contacts()), it
dereferences the uninitialized list head and the kernel crashes:

    pc : mt_release_contacts+0x5c/0xe4
    lr : mt_reset+0x30/0x70
    Call trace:
     mt_release_contacts+0x5c/0xe4
     mt_reset+0x30/0x70
     i2c_hid_irq+0x15c/0x210

This is observed on a Chromebook (MT8186 based) whose touchpad
(093A:1806) raises such an interrupt during hid-multitouch probe.

Initialize the list head at allocation time so that it is always valid.
The existing initialization in hidinput_connect() is kept, and is
harmless since the list is still empty at that point.

Fixes: 47a9acc1e720 ("HID: add HID device reset callback")
Cc: stable@vger.kernel.org
Signed-off-by: Cai Chen <chencai5@huaqin.corp-partner.google.com>
---
 drivers/hid/hid-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 7a3bc4fdce4c1..c96568ce743fe 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2611,6 +2611,7 @@ struct hid_device *hid_allocate_device(void)
 
 	init_waitqueue_head(&hdev->debug_wait);
 	INIT_LIST_HEAD(&hdev->debug_list);
+	INIT_LIST_HEAD(&hdev->inputs);
 	spin_lock_init(&hdev->debug_list_lock);
 	sema_init(&hdev->driver_input_lock, 1);
 	mutex_init(&hdev->ll_open_lock);
-- 
2.43.0

