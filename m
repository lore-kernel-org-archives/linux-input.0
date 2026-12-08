Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726141;
	b=WIgSsONlz2atfyMjrIwo46UWuQ2eClkdnbqEvb1PEyyuEsb5avAwG6MX8jn92oStHIFd
	 b2YU/0ZBQpDwkZitmW2XeO6d+t1o5sM/mioG0RjtIfLbHgFy/GrI3GHUw6YaYBPqzAzym
	 k2nA7MkEUxeMR7d5XIigQw42dGeBg08ZNbjNlaqKnQbLoSYcMDOd9ECrXB1HpqsZUBkR+
	 esha0fNfk7PnK7cfjPYVlCJ0e7/xRi8r1OJHvbC1e1f1eKR2GBGNp8l9IOcsQEtrLz0ui
	 IVkdtSNwCKCI6wv6kRxbBtFuW/N1EAnfc5GIj/3XwcVobzJyF8iweoaHcORRSua968w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IJc1mvRcVciEF8h8WkxVPngn2A2rDEMWqA8Za3/MJic=;
	b=1n4BOjjlTQkUSSZhMolK6+UQi7Yn/lKqu3RS9hWl2DXtXfTzcvYf5VUdDlwXlvWHsJS+
	 +r1Rg9+gVga9z8hwFDQTV6ZzztfrQZH6YNxndVbe/JgOCFw1iSGqmrj4YcvRxOWYSU8re
	 ECZvnkEje/JHD3nMomXeL4OB7KqBT7NdmQqNJY3hpRM9mV9ejF4fAZudtAwhMRGUx4f4E
	 fBbEVBwWfTunPZltfi+kllbo21mWVqeCnk8LgNpULm1Do3P3THv2QKvrzDWbWoVILKkpH
	 pQgdqyWtIB/ZUiY1zdWUsq5q2S1X6zfFTT9wP6iAFBcnt0MKt4T8Pr7G/MzwNr6gcOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwoelEve;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58A7606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 10:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwoelEve
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so3150247f8f.1
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 02:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726139; x=1797330939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJc1mvRcVciEF8h8WkxVPngn2A2rDEMWqA8Za3/MJic=;
        b=vwoelEvenY5fEBWj+umE1KeG0J75Lhi9oLOKN/n1lsJrpTVuIOshaIRUdoLOLzK6/W
         GpBO6cIJ3aMDjnjHxyHvBp0EXpERgmWbzU7Ne6XqVHzTTV6ggeWdrk9CaYmoGiwD/1LC
         iEiIdx6wVXxGztKdIN3I8DwTk90k9J/nAuaTgrrHM9UEihee4Gx9Y6kTuHxodXDbS2ub
         nHVwAK6J2tJ6jfxQ33/32MuUiQkpPuRlGAdoNkTVyq5Jc5j1tLSUhOjv9DLZT8bSIBhj
         CYRF8IWE8D1tAJPqRbVBrTxWYnZ7NMKNr0Dd6Nfz9gFjvEu0CqSflxtikNHXYpLnjTSx
         LE0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726139; x=1797330939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJc1mvRcVciEF8h8WkxVPngn2A2rDEMWqA8Za3/MJic=;
        b=hMKrJETm/RNgmNQGtOFvGEnzTg4ntTfYplsTzHkyLGTti+oC4dZ5fGZeS0LWH5WwpY
         H5kz8DOH+9thOcqzzCXj0YiKznw7cyJ8BifIBauxCROmnuLHOAg1BkoMBwEymuKWtKRH
         kXR52dChCWRywIRyKieBRZnjKHdpTDdHiC/y3RYIMZqYY3jYnXs7rKIiymzJQWckdkeE
         Jh2lGkJ8p/8WQxBOTCpS56oZlXlXfpqaSt0jhKP3FAt2LQuHubweQA9U18/d6QcdQuoH
         c/rPTvfcK7jcoRwlLTwEGDtzuXOWioEg7Lufx2v6Xs6dE8UgM7u3wz9nsAV4b7pbP4Jg
         zGfQ==
X-Forwarded-Encrypted: i=1; AL+hErE8OzbvMz69fa3HXKS2YsCFUHKsnHGFBPgK/7z9zTNWA3uUhLeYNgwc7Ijx4Iov6hk7tg12TfEqqJem2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBkt0vhpX73dF6ReDg6BWvLHuy4GfCRN8K9S6nsdelMqjFqF3+
	w+GuxDLQ7wzjC2Iuga49iAspS/LP3N5idL9VjE7w6i4vfuH3OohjfF7j
X-Gm-Gg: AZFdTZeAxa6Q4M7E5oZKgizcpu4mH+v3RzNoqy0q91cjLfseAISpKkMDbe+CZDqplkl
	nzU2fBQd0MUkBsfhOjqH634AhTypA/Icq5T8TQpyh/DuiAD4BiWCiiecOUVM3iSXZByXPyvzhLS
	Q00LK9hCc+MeRuyuJRhfdJVVVC5KzchP4i9HluGkm5x+KPgNq+qO4r+VaEnKkjS5rEYEchtGxzI
	i5qzJ7SiZpWVVHFHdCTHNIw84f7Td9PEpjcK6fRdFBTh30BftB+Ev8xs0J40klw/8MHnijoB+Ub
	o5oY5elIErchgA85v822jfjilDrey1VlA/f5goN2Ew20/kchX6XOPNUwwSq3/5wfT4stj/AQ3WC
	z4w+femQwLmG8T8nuYzVJH4aHthzTSxdp2kYqrXkxk9iyasy/UixsBLDes2kE34HK58wsFDtvkZ
	PzT7DNh6kOHdudsvG3b87eQ9JEaxj3Def32t8T0/YPnB3Riqa8kehucGyHkY9wn/0wJs5rLFR+b
	msEpqXvKZAU37HKGuVJgtteCwldAg8e8qHrC4AjiHcosFUYBUmopm4IwlbWJ5aCTgF9azM29AmX
	zvPOTePw2JMlluOumk3de5lv
X-Received: by 2002:a05:6000:2282:b0:4a6:8012:197 with SMTP id ffacd0b85a97d-4d1e291ed97mr27682020f8f.2.1796726138894;
        Tue, 08 Dec 2026 02:35:38 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:38 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 5.15.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:23 +0100
Message-ID: <20261208103526.781787-2-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

The 5.15.y backport of upstream 76b0d0baa9ae, commit c2c3b33b3c0b
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 5.15.y fw is a plain pointer, released only at out_release_fw, so
each write to update_fw with a too-small firmware file leaks the
struct firmware and its data buffer:

  __kmem_cache_alloc_node+0x367/0x5e0
  kmalloc_trace+0x36/0xa0
  _request_firmware+0x2ad/0xa90
  request_firmware+0x41/0x70
  elan_sysfs_update_fw.cold+0x35/0xbf8 [elan_i2c]
  dev_attr_store+0x42/0x90
  sysfs_kf_write+0x114/0x180
  kernfs_fop_write_iter+0x337/0x530
  vfs_write+0x54e/0xbe0
  ksys_write+0x116/0x270
  do_syscall_64+0x88/0x160
  entry_SYSCALL_64_after_hwframe+0x6e/0xd8

Go to out_release_fw, like the other error paths after
request_firmware().

Fixes: c2c3b33b3c0b ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Stable-only: mainline and 6.18.y+ use __free(firmware) and are not
affected. The same fix goes separately to each of 5.10.y, 5.15.y,
6.1.y, 6.6.y and 6.12.y.

Same code as 6.1.y, where it was reproduced with kmemleak (20 writes,
14 objects reported before; 170 writes, none after); the trace above
is from there. Not tested on this branch: the hunk and the out_release_fw
path are the same as on 6.1.y.

 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
--- a/drivers/input/mouse/elan_i2c_core.c
+++ b/drivers/input/mouse/elan_i2c_core.c
@@ -665,7 +665,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */
