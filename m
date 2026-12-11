Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981658;
	b=h8hXJtTZ1FgvgFbIi1Yf3jWabCbV6Lhw/GXfKqxv/sZn+N8NU4BKHcc1XKA51F7giAsl
	 h3T9z7sd/E6LXYPtDhpKmdij0+eXUS2gmPGsth8NeFyPFff8tlQqF0+6T3gpdO9QEud+n
	 3/RDlMmZ+2Cl/dwC8TKcgzczcH0ctQ4y5tkSuiafDtsHPw0Pa6aR3znfOPNCEPCTWSTxR
	 +OTV2nbWcs0ZMAjrA0EQtGY6/Zo7d/eAO64guznNX+QdouUd3dzIjbRTmB3xRMFVt3UrS
	 83QyK504qrhx/whmgcEHUvvHsV7G0iUDqBdkiCDJEX3mQwIITHXkQD5c+wXzNdY9qTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981658;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=4AOUJuwOpEWr3GYfgyL5Fq1UCM2YYfLyQuyUP4vmJNw=;
	b=dYmNUKLKeaRJa7wgX/GpaPAy94cDCgPFcr3DF7PxCMPBDNR+zxzl3X0mrGgMsbGTWvM3
	 NwCnQm5HXtE85EEwdbJsauOSQjUxZOMv2hTU+wuPvjvmD74PhIL2vhGnio74GUzXCkIg8
	 OKxN9fuJVv0K3FW+WUkJQUkeceN06Pj8PXzavlueLPbNwrT717Th4uFLRSyf0pbIKPhgG
	 fsvk9EaFiLfwFsMaL5sbu1x1Ml975WOou/ZaIcZZxdQ0DZ5QZ6FMyofO0aSiSB1Wlr9Jx
	 4XyX79jp2SOG5zB6kxEQ0xLGXjP7dLb89X74htSs5Ong8XQV8YTYsEiUCeDQMZH3Slg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=RZ7vYTWk;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0214606A31D;
	Fri, 11 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0214606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=RZ7vYTWk
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7096fbac3;
	Fri, 11 Dec 2026 17:34:13 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: "Derek J . Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] HID: lenovo: create tpkbd sysfs files after driver data is set
Date: Fri, 11 Dec 2026 17:34:11 +0800
Message-ID: <20261211093412.604162-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26473ffd503a1kunm122daba0d16f0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGkseVh9DGRgeQxhOSUMYS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=RZ7vYTWk+0K3S+y9bODw0k8WrYJxGHTQ7+DbXZmylHt0E7h5tb4JnHR2ME8KVXrmZy5ryRJ+7dQcleXr5AYpU/HoljxI4SAhR63P3oQ4MFriWIbBATetXq6WrzSZNDrKuGRdlBlHDjXIb45Kzio8XEcOh8OJOiPeGyfUybtyPrg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=4AOUJuwOpEWr3GYfgyL5Fq1UCM2YYfLyQuyUP4vmJNw=;
	h=date:mime-version:subject:message-id:from;

lenovo_probe_tpkbd() creates the six tpkbd sysfs attributes before
allocating the driver data and calling hid_set_drvdata(). The attribute
callbacks use hid_get_drvdata(), which returns NULL in that window, and
dereference it. Create the sysfs group after the driver data is
installed, matching what lenovo_probe_cptkbd() already does.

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

The window was reproduced on v7.3 with KASAN: a uhid device with the
tpkbd USB IDs and a matching report descriptor is created while a
kretprobe delays probe() after sysfs_create_group(); reading
press_to_select from another CPU gives
"BUG: KASAN: null-ptr-deref in attr_press_to_select_show_tpkbd"
(Read of size 4 at addr 0x660) in 3 of 3 runs. With this patch the
same read returns 0 and no splat is logged. The same ordering is on
v7.4-rc6 (292ac9b693fa) and master (b3b75d4f18c4). Builds with W=1 and
default options add no warnings; checkpatch.pl --strict is clean. The
reproducer can be provided privately.

 drivers/hid/hid-lenovo.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
index e997d0cf2672..175350bd1818 100644
--- a/drivers/hid/hid-lenovo.c
+++ b/drivers/hid/hid-lenovo.c
@@ -1269,10 +1269,6 @@ static int lenovo_probe_tpkbd(struct hid_device *hdev)
 	if (!hid_validate_values(hdev, HID_OUTPUT_REPORT, 3, 0, 2))
 		return -ENODEV;
 
-	ret = sysfs_create_group(&hdev->dev.kobj, &lenovo_attr_group_tpkbd);
-	if (ret)
-		hid_warn(hdev, "Could not create sysfs group: %d\n", ret);
-
 	data_pointer = devm_kzalloc_obj(&hdev->dev, struct lenovo_drvdata);
 	if (data_pointer == NULL) {
 		hid_err(hdev, "Could not allocate memory for driver data\n");
@@ -1286,6 +1282,10 @@ static int lenovo_probe_tpkbd(struct hid_device *hdev)
 
 	hid_set_drvdata(hdev, data_pointer);
 
+	ret = sysfs_create_group(&hdev->dev.kobj, &lenovo_attr_group_tpkbd);
+	if (ret)
+		hid_warn(hdev, "Could not create sysfs group: %d\n", ret);
+
 	ret = lenovo_register_leds(hdev);
 	if (ret)
 		goto err;
