Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087831;
	b=Ng4Mx+QmqvAmQ/tr0lKGqTXZuat7HhQ4fQDSS79oN4ZQhPuun6oJYFNiPDRHTnOlZknO
	 QFmBTB6w2GsixGHcIRgA55/fv/Jwtq0/XVyxHJjUiQA3GVTvTIdYdJeQxCvuGSJp5buyv
	 1QrkhLyiPXXQ/l+mFW/IIRMLqn82/IGYwlUYrS4+Vs0OB3iXr3XIPg2VPYyoXC/xGdrnl
	 jQKKqO1SwyTPRbWUKRTHn0B8pOkBq9q1G8n/p/KZU0IeS1lwFRGnVkscvtlbqzMspLK9g
	 Xno/2vfFHyCVDm2U7f+IVyfm9dvp4tC/egTu4WfY+0gdPic2wOtWVFoYX+FSZn3xtXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087831;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=w45JK94zw6Gv9B/b7jjQbR3dofyjC6TZt9oJEi4Y4sU=;
	b=vYB4aNCGNW47BCaiwUuOEQxbInInrs4FmxV/ZNj/LqwJdCHVuL9zRZIy26pJa/UPe4eM
	 rcGXFkDxx5xIbdT40GBQTYs+VtuC8K4cm9Alz9oFJQk0w8G4LVbF2RH4JGuiuBzz8jru+
	 7yn7uLi+IvDyU9ayd7ccxJtGrl3iNMl2r7x+QpwL0c4A8KQz0jbnD5gxT7JOzwbi37JK4
	 xWyxqiNQpfa/7BIKa+6i55DOWZaIP7RA0YZI4dkoPOGvzMflLFHAOos5211pNuwqg2Dka
	 6+stpSEDleDLqqTqUQmVNWivWoqemQ2U4JQEf6WBKMy4Gz5mP2qP1TuTfgPRY5p5SxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Gf5SL6n6;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB550606A325;
	Sat, 12 Dec 2026 15:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB550606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Gf5SL6n6
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b06b537;
	Sat, 12 Dec 2026 23:03:45 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] HID: hid-lenovo-go: initialize LED pointer and completion before sysfs
Date: Sat, 12 Dec 2026 23:03:43 +0800
Message-ID: <20261212150344.3844351-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ac80fc103a1kunm7feb5a9a120f59
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSE5LVkIaHUxKTEJJS0hDGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Gf5SL6n61v7v13PGgJ6fWtD4LNi7hBGB74z1qBdXPqomLPpEiPCgrNsMVyYllRtMWa0dQBxO1R80xNuAEc3XxVvwkr7kWGTVzISHYeRZhvgqVDjvqVxeqpA4MHxXOBxn/Htut7n8mOtjWviheVD6kj74fvudIktsYygr6WdOIXs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=w45JK94zw6Gv9B/b7jjQbR3dofyjC6TZt9oJEi4Y4sU=;
	h=date:mime-version:subject:message-id:from;

hid_go_cfg_probe() creates the gamepad configuration attribute group,
registers the multicolor LED class device and adds the RGB attribute
group before drvdata.led_cdev is assigned and
drvdata.send_cmd_complete is initialized. The sysfs files and the LED
device are usable as soon as the registration calls return, so a
process that reads a top-level attribute or writes the LED brightness
in that window reaches the driver callbacks with the fields not set up.

hid_go_brightness_set() passes drvdata.led_cdev, still NULL, through
lcdev_to_mccdev() and dereferences mc_cdev->subled_info; with KASAN the
read is reported at offsetof(struct led_classdev_mc, subled_info), and
the callback then oopses. mcu_property_out() waits on the all-zero
drvdata.send_cmd_complete: with CONFIG_DEBUG_LIST and
CONFIG_BUG_ON_DATA_CORRUPTION the wait ends in "list_add corruption.
prev is NULL." and a BUG in lib/list_debug.c; without the list checks
it faults in list_add_tail().

Assign drvdata.led_cdev and initialize the completion before the first
registration. Both only reference the static go_cdev_rgb object and the
global drvdata, so nothing else depends on their old position, and the
error paths still return directly as before.

Fixes: d69ccfcbc955 ("HID: hid-lenovo-go: Add Lenovo Legion Go Series HID Driver")
Fixes: 325262fa1d2e ("HID: hid-lenovo-go: Add RGB LED control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested in an x86_64 QEMU guest on a v7.3 kernel with KASAN, lockdep,
DEBUG_LIST, DEBUG_SPINLOCK and BUG_ON_DATA_CORRUPTION, using dummy_hcd
with a configfs f_hid
gadget that presents the gamepad interface. An environment stub sets
the IN endpoint address the driver expects and answers
hid_hw_output_report() the way the device would; a kprobe holds
led_classdev_register_ext() in the publish window for 3 s while a
process on the second CPU reads product_version and writes the LED
brightness.

- unmodified driver: 5/5 runs with both triggers inside the window;
  the read reports spinlock bad magic, "list_add corruption. prev is
  NULL." and "kernel BUG at lib/list_debug.c:25" with
  __wait_for_common <- mcu_property_out <- version_product_mcu_show,
  and the write reports "BUG: KASAN: null-ptr-deref in
  hid_go_brightness_set" (8-byte read at 0x2c8,
  offsetof(struct led_classdev_mc, subled_info)).

- with this patch applied: no report in 3/3 runs; in the two runs that
  repeated the completion trigger with the matching fixed module, both
  triggers completed inside the window (the product_version read
  returns 0, so mcu_property_out() went through the wait; the
  brightness write succeeds).

The module builds with no new warnings before and after the patch
(default and W=1, x86_64). checkpatch --strict is clean. On v7.4-rc6
(292ac9b693fa) and master b3b75d4f18c4 the order is unchanged and the
patch applies.

A reproducer is available privately on request.

 drivers/hid/hid-lenovo-go.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go.c b/drivers/hid/hid-lenovo-go.c
index 318b115..026b2c9 100644
--- a/drivers/hid/hid-lenovo-go.c
+++ b/drivers/hid/hid-lenovo-go.c
@@ -2365,6 +2365,8 @@ static int hid_go_cfg_probe(struct hid_device *hdev,
 	hid_set_drvdata(hdev, &drvdata);
 	drvdata.hdev = hdev;
 	mutex_init(&drvdata.cfg_mutex);
+	drvdata.led_cdev = &go_cdev_rgb.led_cdev;
+	init_completion(&drvdata.send_cmd_complete);
 
 	ret = sysfs_create_groups(&hdev->dev.kobj, top_level_attr_groups);
 	if (ret) {
@@ -2386,10 +2388,6 @@ static int hid_go_cfg_probe(struct hid_device *hdev,
 		return ret;
 	}
 
-	drvdata.led_cdev = &go_cdev_rgb.led_cdev;
-
-	init_completion(&drvdata.send_cmd_complete);
-
 	/* Executing calls prior to returning from probe will lock the MCU. Schedule
 	 * initial data call after probe has completed and MCU can accept calls.
 	 */
-- 
2.43.0

