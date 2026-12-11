Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988151;
	b=bWMjMO29eHO/gy+Z/EbsfIQ0f8X2TVhkfNNNuZopKi20tXdX8Lnd9wBMK1TU1mUwwjWc
	 A6BnRzynUe87mZxZhbRvO5suS+08D3mGT/jU9uegVE4LMvYnY/u8B4fH/y3rYJ6j81wFh
	 za/eGM5ZSWfGOycYHbMRG+xWYvBcY50sbJ1WTs3t1IBO5WZoI/fCWW7e8Mvg1FLt8IrNN
	 ZHy/2pUr3D1sH6VlLCIlYbhuX/2qgo0CMOz/rJjrukflHhECk/yuN25nk/mMbXXgIUhIi
	 vLWTHsSKO5hpwiHuV+Yk9liDF56xDDuNyoWQD+RgkaqiUh20XiWdZa2QNtC1J09AriA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988151;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=jdmTDFIRIjfkWv02Yccvd+HbHAajsaOt0kQJSwOtlHc=;
	b=W01dS5xfKQn3FIzvRn3vdBhpJu6OzC1f7Z4xgJ/be3UhU8lXb3J7u2Ek174gxenQw6ve
	 a3ur5sbzVpYD+EiW2cMuvGiBtlmOhzCbq0N+ZPFkkX0TNKDhjqxoc4wImp95y5SFBA/at
	 y/OgZV+Ah1L1W0aLA0ICyXWTK0Y0HL58esGqJxz+WjDH9yH9tXMg7woHybeUDpeBXj8Mm
	 5k2qOzAWTz/y8ahg28193EpQl2y4JgpGrHFtOiVdOgJqpBpDrI4Y6qUsdRYubYlTDCFG8
	 BNKNcvtBOfrqyTlrLo/8Ox6jlv0uC+mCKdk8Q/fk5B7+sS9YVg6Cdqtj+xVy4FtUCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Va/Xcjcr";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC16606A31A;
	Fri, 11 Dec 2026 11:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Va/Xcjcr
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709a5e91a;
	Fri, 11 Dec 2026 19:22:24 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: "Derek J . Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2] HID: lenovo: create tpkbd sysfs files after driver data is set
Date: Fri, 11 Dec 2026 19:22:20 +0800
Message-ID: <20261211112222.956254-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-263073@kernel.org>
References: <sashiko-outbox-263073@kernel.org>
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
X-HM-Tid: 0aa264d7093803a1kunma8ad35a3d847c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhgYVk8dGE8dT0pKSUxJTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=Va/XcjcrPZAdrUBBRNg0SKlppwt7X5oe+xvff4eQCaKrxeW1twPLS/QqmnWQur6ouw6ifNxU0M9HJ4NJxR0FQTaKkbVAniQFy+6FueHEpSAjU/lafPnx4UarlWY/nFuUqp4X+SApeeeBRd/+WvJrdK9CWMcwb3VOU2e75KtlGYM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=jdmTDFIRIjfkWv02Yccvd+HbHAajsaOt0kQJSwOtlHc=;
	h=date:mime-version:subject:message-id:from;

lenovo_probe_tpkbd() creates the six tpkbd sysfs attributes before
allocating the driver data and calling hid_set_drvdata(). The attribute
callbacks use hid_get_drvdata(), which returns NULL in that window, and
dereference it. Create the sysfs group after the driver data is
installed, matching what lenovo_probe_cptkbd() already does.

On allocation failure, return -ENOMEM directly: the sysfs group has not
been created yet, so the error path must not call sysfs_remove_group().

The crash seen when the attribute is read during the window:

 BUG: KASAN: null-ptr-deref in attr_press_to_select_show_tpkbd+0x2a/0x50 [hid_lenovo]
 Read of size 4 at addr 0000000000000660 by task cat/4738
 Call Trace:
  <TASK>
  attr_press_to_select_show_tpkbd+0x2a/0x50 [hid_lenovo]
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  copy_splice_read+0x2e5/0x590
  </TASK>

Fixes: c1dcad2d32d0 ("HID: Driver for Lenovo Keyboard with Trackpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/hid/hid-lenovo.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)


V1 -> V2: Return -ENOMEM directly when devm_kzalloc() fails.  The sysfs
    group has not been created at that point, so the error path must not
    call sysfs_remove_group(); this was reported by the sashiko review.

Link: https://lore.kernel.org/r/20261211093412.604162-1-yuanfuxie@stu.pku.edu.cn

Builds are warning-free with W=1 and default options on v7.3 (out-of-tree
driver build) and checkpatch --strict is clean.  The window trigger was
rerun with this version on v7.3 (KASAN + lockdep): the probing CPU is
held for 2 s after sysfs_create_group(), the attribute is read from the
second CPU in the window, and the read returns 0 without any report
(repro/logs/07-l2n-patched-v2-retry.log).  The unmodified driver crashes
in the same window 3/3 (repro/logs/02..04-unpatched.log).  The reader
poll limit in init.sh was raised from 1200 to 4000 because the moved
sysfs_create_group() is reached later in probe; the trigger is unchanged.
Reproducer available on request.

diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
index e997d0cf2672..c045b9a12a88 100644
--- a/drivers/hid/hid-lenovo.c
+++ b/drivers/hid/hid-lenovo.c
@@ -1269,15 +1269,10 @@ static int lenovo_probe_tpkbd(struct hid_device *hdev)
 	if (!hid_validate_values(hdev, HID_OUTPUT_REPORT, 3, 0, 2))
 		return -ENODEV;
 
-	ret = sysfs_create_group(&hdev->dev.kobj, &lenovo_attr_group_tpkbd);
-	if (ret)
-		hid_warn(hdev, "Could not create sysfs group: %d\n", ret);
-
 	data_pointer = devm_kzalloc_obj(&hdev->dev, struct lenovo_drvdata);
 	if (data_pointer == NULL) {
 		hid_err(hdev, "Could not allocate memory for driver data\n");
-		ret = -ENOMEM;
-		goto err;
+		return -ENOMEM;
 	}
 
 	// set same default values as windows driver
@@ -1286,6 +1281,10 @@ static int lenovo_probe_tpkbd(struct hid_device *hdev)
 
 	hid_set_drvdata(hdev, data_pointer);
 
+	ret = sysfs_create_group(&hdev->dev.kobj, &lenovo_attr_group_tpkbd);
+	if (ret)
+		hid_warn(hdev, "Could not create sysfs group: %d\n", ret);
+
 	ret = lenovo_register_leds(hdev);
 	if (ret)
 		goto err;
-- 
2.43.0

