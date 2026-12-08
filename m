Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726137;
	b=B8q3DRJpWKPftAGKVf4zi22I2sYOBmfBzQEW/ruPnWvb5VdLlZDFOmPRfuPiIQQ3caM8
	 FmqjVVPaONCXhFTrYIB00jNzbAzbXhUKaUmFMA9cguTS6edLT6/fblk0BuWGfcZ4iKGhW
	 VWdZ0tbffQf7ODfYi3NIDydUiG7wYpzOMJSkn+M4+cnYCHUkUdGJoA7DcAaHuGVy8BBZB
	 E6tq+7kjRymNXxI0upnLE8DrrAsq3p+nOrGIGDn+J+PkrlyANvNEhruxckVHb4SLU/bo6
	 iEMSj1n9cEeUs1BcctDqqlHSk+Lq0sGldVzPatnZmsN3Tpc/AjbPA5Ka5ZXgRsZ+uXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y0nbPS5SvQs9Rcx5FDd/hEucTYuErAY6MDHmRMR2cBE=;
	b=zx7d+mjFEL3WJU5zvSeEYHChurdDj+AJVBj7PPC82Zmwi7l4cN5MorFmB1XHVTx1Mrk7
	 bKgWPr1ywh5RhSysqfw7O2x2Bwwx2/NAgHxOxdNIiieWwttaSDQ6NXchRSjLWWgRXsDik
	 VTH/AEg+yiygkl2S2Zo+bQOqZv5qJvXz23bstkGOZG1MX85hi7WOu1ju12t2VyqRbPukh
	 ErBi6/W+zYYmPiMEu3wwCQBAlfSEoBOfSvA9wIT4CiZr8whJclxR0x6o8yCyCq4nNBnVd
	 RhthB5TQfFsRCxrBqN9g1ctyXdpKeICkHxplw+K6VU3b71F9U0dNkRxDTy7wPWOR3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACWDlqf0;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71613606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 10:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACWDlqf0
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so3537561f8f.1
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 02:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726136; x=1797330936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0nbPS5SvQs9Rcx5FDd/hEucTYuErAY6MDHmRMR2cBE=;
        b=ACWDlqf0sQGycTxEc2AOb+KkW83ja+VxbzMHUPfM73EfuwCp7ylSrfI+f1+eI4ZcOf
         ny+IAx5ThtiMahB/riwxiKG5m0KeTceFLFqQ0yBJqgxyu4vbF4Z5Q5/m9H1o3i0wEbAR
         eSZ4m3hCe5bqMtq4ZkO+m9Tu0AxkovAhyQRqdcrShknJRVg07fTVOeSldPMPOLkIWXrL
         2JfCUXpVzXiTS+Q2k+Wki3mLECVfnNjygLVi1TPqGSbuCLuXenGv4WwJG6y9yJONYRvL
         31T2g2NaMnNQkP/l4vhnNjhHKmfeFIONq8AatYTiewXmEWh/CCCs/vuiDLbN6ySpOEwZ
         62Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726136; x=1797330936;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0nbPS5SvQs9Rcx5FDd/hEucTYuErAY6MDHmRMR2cBE=;
        b=YcetjwGMK0j5nCQvCNPOAJASC52MMKyeZqBYAMZgcaXokjP88OzGwnS7oGXnGHS558
         IRZFnTNj3S2NB7oJshLCxEWwG9Va0+LbUAHbVuoeWtn3Fk4tQB9TrlfmD8rw/7E79aAz
         KYfKwr6Ef9esPAzTvnsMthKtzE3Zu6bGKufj5grlNa7ulROEqVjzIw9y0R0C+DSPA4vH
         INyd/w7mb5Ek3qV3iddkTePN28UO9G8x5KEUDqZzkC63orP6K2bG3YJc+InyUeTa2e57
         VUxpX3X04/tBQmXywvIERbjzgLe4CFsm61MufYC7j9yvAp1OQR1AytIPn8vAjGaRNOx6
         tfHg==
X-Forwarded-Encrypted: i=1; AL+hErFZZXnC9ecIZyc3gtJcmlwMNOunM2fxwuVPbJhGEMW1J1/Cgor/uX4URAGnNSf7pJtNWnQ0qUg65gGhjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGw/R6UBYIT67hY7+P1GXNxiqG9bAXxUXC3Z6lDPRXuBhknm/o/
	nE1BySs2/pLhaNFnLQvTyRVeP8MkgG17OaDP0PEpr4iI+6gbiNCUAarBSYNo7NZKVYUv1Q==
X-Gm-Gg: AZFdTZf2ja+U6sGqTxPgq8VfDObThVtrYlOt96uXWA0h9yE2DyF8+jXRM9y3JvuqnBt
	gj9ZSbwYPGwscWr/cGb/zkkz5yluD7kOaoAfUnuvvZw33LpOmvWMv7Z06fHv1tdsOZHG8MPAeBv
	Lvl98RXFPqtWY8jbCxTdRTS4j9mfTRxYFS5W+0bAbNsBNGDJgzRG2Kr+UhCp9Ek+c98qT27JcgK
	xz9GE5KRJJ1l2TNc3FrTz8fHtbbx8GvkQs9biCQZtt+z20TTpWwCcBzWEZ9mSBtHXJF83c9lTLO
	RWJURAC8fyFKZQWkJSUYcVovCI8fvW8/Z////vD1eKgwsSCaGLFcSFphomZa+9NNGt74yovG9My
	v8b+8bOYEMk84x6/BuCuIOQURRxSsfI9dm8vZz1skGkKoyLSlZfyeNKHjY2kxbBQByUiq4ab0N1
	ULqNc8WzmOnPIX2iRh7yn7003RpPKymtmPSz9znKpsMUqsLPxKUxalCW1ducf2yrspvqdfxJbmN
	00Lnj2ubd+sdd8svYsytTIvbh6L4IExfXOEx/RyUzAWKwPIvOSjNNSHPG7aSdjszxVuRwd9cHir
	cxDWxbQ1l9XYI5lFVTn8MWXx
X-Received: by 2002:a5d:59c5:0:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4d1ead4ec03mr29285177f8f.42.1796726135641;
        Tue, 08 Dec 2026 02:35:35 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:35 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 5.10.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:22 +0100
Message-ID: <20261208103526.781787-1-andrey.misyrov@gmail.com>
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

The 5.10.y backport of upstream 76b0d0baa9ae, commit 47b52b98edfe
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 5.10.y fw is a plain pointer, released only at out_release_fw, so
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

Fixes: 47b52b98edfe ("Input: elan_i2c - validate firmware size before use")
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
@@ -627,7 +627,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */
