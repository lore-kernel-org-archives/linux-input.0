Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726144;
	b=y7SEmGpvnx3xhjHUqcKxlLHdnsBwFciRGVu+lLERoBd3b39xfmdxw6W/6GxDpxeniZE6
	 z/dFe1chPqWZum+sXknKBkT7yppY5FNkb3RN+ssgRMAYMrAgsx3go7vCAXDkU3k4WjjUi
	 TVfJXY5xMKHp85qClDA3kJew5wmmH5VfgSZtFsyLqEeXIMcYT7FaJ/U/j0zSOnM+DoSv0
	 OQ+aJJ62VpYQ+1KKvkzFG4r3jAIrSinQJQpKj9Htmh36loUNy5RC99B+s/K8FVsMKnXuC
	 eIGiCixts5Kqr34iyKnwsnz7WRZMmf5HimGa0y+2BQgGMmro7TiXiJ/0Cttg6zubxvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uscsd1NY1soSV+YICs+E/WQKu3d2rQNOJK8gZXuB55w=;
	b=BzI+RQjyXxencEn+LvtiV3AtcxShjA3Ip7QGedJcKblFa5fA9bslKh5iH3yIY501eyNw
	 3UkIxut0TuHlIzf7ICHuQaQ7dF+iuk1fE+CHlK5POX1qLWAGobPMd2OSiFWMZT3zURxWs
	 CIb22/hoiS1EhRLcOLpnuLid63+5GmOw2BQN1ELzUq5JJFgDjBI+N92temsFDKu+/Qpns
	 Wn7j0IV3IZaVkwMHv81cd5/3wTpySsAYhZ/FZfcuAc7sXHbcXWrnL0Wz4vhHHem7Q8uJg
	 IiZ9XObN8FguJaVW62wF0N/wZ6A5UHJjrH0KPqttXW//wxL9HRp0+5aRLYoCKV1t6Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duL6vVSV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB75606A333
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 10:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB75606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duL6vVSV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so3407353f8f.0
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 02:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726142; x=1797330942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uscsd1NY1soSV+YICs+E/WQKu3d2rQNOJK8gZXuB55w=;
        b=duL6vVSVoMWdZkKswjclitSN0UAVFSRaYQoPRCtAHpt/HoEbhIaFaJY4dVyU8TZDMB
         vDMFfoCDPUiZllg3DHFKwzpc6CENAPuDCXeJmGmLZBZCa2wk0jiZzo+94JQVtytZOmia
         +xyknm9yE8hqDjMbMzAeuEVWbP+OCatehWQXRSZDLcjpAe9/2BAvrgOFGXi6IuiyzlQH
         fREvVS5rPXdv5Wknpnk33umY0huLejQFDOoJLPwo5y3pEuJwy6AS2ZD4/LvGxGraettf
         NlPENX1h2RnVsNxX1iY8X//kFTl+YpNKYXvx6GbXv5WgagEJl+bjNeoBfDZrNFBozhiK
         3Sww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726142; x=1797330942;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uscsd1NY1soSV+YICs+E/WQKu3d2rQNOJK8gZXuB55w=;
        b=iM31seH5o/ivPWntAy5L6WFWoJabOpxhHTWHNVb7JNqe8oA8N3x8MCvSzyXQoc8yIv
         BYFcQTQTeoCRFnCvxpq6MlC+2bnnecMcGKRq6azellHXEo1DT641rR8ARnejQA/mNs3N
         WRy5X6LYjxM9XJfHS1GqMAfQ27fGg6bbIcQ8K1Y4rvfQ+1ms1lzGqujzsJjvckd2TeHi
         lZER10QqonqofO+Kcf6z2RQCIMzU6TjsjmIru9WeZtx/kikjUrolAHOUVrFljCbu9Cb9
         WOPd9qMQUhMf7HoQuOfT+l/TTUxR85zu2MROFkHFHaIdGJs4pyphZ6bknsW23xzL4kAU
         jdJA==
X-Forwarded-Encrypted: i=1; AL+hErFfLJMotaHPRbXw9OnwGemPAppmXAX620eMB0Q0G9k1whYcUn2eHMJM7LddCO/jw6d0VLjmau8imkgtQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHIuiotVQen2LwDziGoaVeQ396TR1RGknkmO/fO3NyvlT6iHIq
	1Yv4HokCmOTk8ykJxfNgYixpuvV7rexGpguBj4F8qbq+8tvMLb5NyK5J
X-Gm-Gg: AZFdTZeVxzcXXTYhaRhT4EjzfGLvE0AiOLSytdqyUwnN6saf4k+kohz7oSmBKJfNXqc
	l0PoQx/Yg1Oz+BZcaQF7fKJZiD8ADxClhaGgWf+JtHBCa/SgAXIqeo3HNZNcbL0aw33ziUkkV9B
	8k+8tsuAywfpiPRbrGuWKm63eaOwavao5ew9x1rs3Ha2y1g2//AlSAQKKPvDT4Ff18eXyc2zd7k
	vEeU4uzj8CTqsxvYaaOgycRo/kcg34TtHSCIDWpWsb1i/kQp9OFL/q6/xA9Jn5sk4RRRL6ZDOxx
	SXZ/qd64e1Bs3UvhLl/o/B01LsI4r1Y8Jknuc4X3VFVhl051PgHA7kF9ffXW7+n77aZPae3iG4d
	pSO5lu7z/HGP7/mH+nlgCXv0HejnODxi3+atSYE0mDXf25VQXB1dPDU9KRmMjlKTk4WJVjJycaM
	r4JyHq1lgH4V1Z9Rn/5e5eaFmpz1vyjapfaXWk6yE4Euye39YJ+qFSodBzsZeNcf3mPMAu/JHkQ
	6QmVWc9NMo0x5e6zLQzo8Nv0Xw+gt+bFFqYveIftWksYqqjZ5VEnlA1z7jsi73X33I64WGaCkSg
	lQwPW98R+QXmA81njrT+RyDD
X-Received: by 2002:a05:6000:98c:b0:4a6:4862:28fc with SMTP id ffacd0b85a97d-4d1e291c4camr25613667f8f.7.1796726142159;
        Tue, 08 Dec 2026 02:35:42 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:41 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 6.6.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:25 +0100
Message-ID: <20261208103526.781787-4-andrey.misyrov@gmail.com>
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

The 6.6.y backport of upstream 76b0d0baa9ae, commit 48b0aa9c08a3
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 6.6.y fw is a plain pointer, released only at out_release_fw, so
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

Fixes: 48b0aa9c08a3 ("Input: elan_i2c - validate firmware size before use")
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
