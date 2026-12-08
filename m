Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726145;
	b=fVXWB4QCfjB2MwAwQGVGQBdYur1rrOkLb1+nRGgWvSrQC0+47q8LgUcTTDAfvZSiZQSQ
	 HzV01kSwBWrxtVJR6UtCSXdpB58bk7i/e62NDEoiuJbcf+xHGeCfDY1ewkfXXYatPT7Vr
	 B01PzF2HLuPEnTM/p8M3aRO5NbS4jvg/93bNPEvf6pygmIYv88k8fQgmTJIQmmexuobfy
	 NNVqdTwkLk6yjihaGNZCfvcMEkvNG06ljH7x2mysKAjRlS9vp+0SpWMbi/w6pgU73Coyd
	 3Y/2SN6dKwlUCJSOZwOjq2IVpL5jMXA35CvPUwD/rV2hYDM+s7wNb3ervRIoMuOP3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aZV09aiYDEgM81i/nLlVx4U01IgcZdv1zohQzp1qiQo=;
	b=DySVfc8mC5CXdSQRvtSHnFXYkKBVxJQrjU1OKQtmqBdvCF5qc9E6nzR/p0j//x/DrijT
	 NHImLnCENVD/7wCnEh0uaPTY+cb6dQiQzUIDO8BZOOSsS0uJIxgj2Q9qIMulEDWuARpE6
	 zbE7hoLoleHsFLVu+XGkTVqCb0w2EwaArz6a2C2GF3iQyUTwBeCxqT00nlycgnFLyfiUV
	 +eNaaeFdYjjAIGOpykPSqhw671tUOaw8bokR7kOhIPW+pkO+NwLuPtnt15VCr6MQ3KN7l
	 TrrBbJ20A/9Cwo2zvnbvO8289WOGpJGwwGggG2WEtHeQGi8R7UwcQpithY+Eq5qD4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaHCf6CT;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E154606A32F
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 10:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E154606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaHCf6CT
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so2617328f8f.3
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 02:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726143; x=1797330943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aZV09aiYDEgM81i/nLlVx4U01IgcZdv1zohQzp1qiQo=;
        b=LaHCf6CTgwqFd14pgsoAPPcdVZmTZgfHTF5/HEoifVysA3S4+nMn3/tizPfWXJMV1l
         Ftu+dXodwTOI1hV3IIjeS9e5tZ718TSJ8f7hJ7Pt7bTfCzu90E7g0jKeyRmt+c5qmgmV
         3y13ZhB77xdC/w6XOHDiutIVDR+iSdEdTtg1I9Etqewq8Q+SU+zphUd73glt3KUjkJn3
         HTRlnOUO7M4rk462oersU1/sOmoT9RDpediwauXExvbKnFXw8wE+AGaBz/SvYiSK/BgU
         giypZpVe0qOMZzMsDDc60/yfPd7osDQyUZF2yOsCxQnUY8aQCU8Eyy88I/ZXfq4+8+W7
         u5NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726143; x=1797330943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aZV09aiYDEgM81i/nLlVx4U01IgcZdv1zohQzp1qiQo=;
        b=e6r07FJOBcZxCehCa35oKNxbgKLrEc7gXWpdrqFhDaQWQBYb8rhi5JoBdhJnTSyorW
         2apJcXBw6XLiJKrwXfBLYBFW4aOZJ9tdOz556Q1axi8tydCkv48Ip2XfsDHSBj7jsQ+9
         V+nAVHoVUPWn8Na61fXGtIpCiPFDvYfYngZdbXdi+83UsDJmOfdxZdIzKcwyGMUKDYX5
         F8btCZqm8LnytJKyHoApUAFa/DmeSCM4HY1CDjFzZUD7Nj1G5qB6JWuQ051BlVrg76RS
         nliP7mvJKexqsMiICj8cn2o56ALeMwsjsOAtAA8S5BkrVDROuAvidLzcpAjbW064lMW5
         jDFg==
X-Forwarded-Encrypted: i=1; AL+hErGObtwl5SShjl/65fSl+UqeyA7/SSGbE2skSfclKp92SCdI83Lo7nRNW0ssqbgKZxsY5BN/kIQ/x3qLew==@vger.kernel.org
X-Gm-Message-State: AB4q+uFThF/R+QrvRkIV1hBHLGS/kxclOZ47xujC4nysPMAMfZNyUuCM
	LX42ZZ5lfc+ocmoj2dNzxDWQgOlIBtX+4+bcDEuVMYVY8KcTLWXnX2t2
X-Gm-Gg: AZFdTZcDwzS7G9mEjXoPMKiyPH95cyxH4e30gI5Jtel3qYkN4KmTAvgWEKd2wHQdm2S
	eargpciIOFntd9h6jw2xZCq9fNrd6mYYol+NVfMvnZ8gNqpUnAaze06HlZrZwqbXup6Hw6x3Vrg
	RFOgZN4LPijkMlkObFHA0yidhDKT+XGSON5+hJXjgatcymU3UOyRFVsw0nlsJ+BfnOnrlrc40I6
	/urDgxvF30wTWrIfdJUzk0ZaR8FGHXm7W9s1U8tkzCqini8s+coWoS4zRtQApZNf59ABdjfmMQ6
	76ZAnH9k0ZlQ3YlIOj84BLaOLssZVouaj9By+p8hmF951CtNQ2A/JQ5kiHALPDAxPC6f+ctybhc
	I/mTs7oPRCfBb5JYXK6S034AR9ZPk6hcj4szW6J3srcQq3dnHiXbjR36uximjgcyc0/D0mPXp83
	vpjZohF6Efur90LW3JKnkeiJiP23Q4fFnwaZjK4npDnkslCqtHZ+8/Cp/4vpUNjcDemzKnUC152
	951n+Pu/HddOoLsHOSlCBpaQy57BaEJSLr8WBl1koKGrr39vGUsrqa5xbHRu9AULPMs3v5Q65IB
	k9HGSmc08sotOoFSxSzw6xIqIGIE7amF1MTwfXeSnoX7Fg==
X-Received: by 2002:a5d:5c05:0:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4d1e8612008mr29653391f8f.25.1796726143542;
        Tue, 08 Dec 2026 02:35:43 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:43 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 6.12.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:26 +0100
Message-ID: <20261208103526.781787-5-andrey.misyrov@gmail.com>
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

The 6.12.y backport of upstream 76b0d0baa9ae, commit 3b37190ad3de
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 6.12.y fw is a plain pointer, released only at out_release_fw, so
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

Fixes: 3b37190ad3de ("Input: elan_i2c - validate firmware size before use")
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
@@ -664,7 +664,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */
