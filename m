Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094841;
	b=tCPPtto3sIq+kV6/fiPnv5XaXI3gnvw7Y0BwKaTA7vZ2ArDd1XntzdLTxyzuNf+40f7G
	 vztpJ++Vg3t1D6GOfNLgXUktpAuqE2LqEJNV4kFVloDn884wJnO+lXhIqNwHLtyYAJWu/
	 trFLLsgCvGa3sG5+Xn0GKSVExJXnCbuJdc56PB6OvT3nJGuys2c1QWLsRMgqIItfWhKz/
	 lH2UzwAUcZ1q5l/Dy+c1JxDogqh04DaxB/PmXFEWs8U8OweEGAV7eGpzkElA1gDu0dsBy
	 tsHlDc5LrzULM40wC2R4wECR7PHC2PwZYwBQf5JSuG1pJ4MRNt+Z/2Co38KsbWQhCjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vfcGdvs6lUoZ04l367oF3V7Lq1hDGQyaJfQfDgUZFXg=;
	b=qcVVYLFEYPnhp1vZzO7386YqnmzmCsnfbay5bDLFgvjQYtq+tcLHIY6YzF1akEI/catv
	 vM7OjSoraR3asCKIEyz5PDUMl0RsldeqyftY7ko1MbeHqKgnnJQjO61Ah76VHOd0q3C8B
	 YVA1aNTc6ev2rkmXzBZhRpGQRwmIo/THsY/+sJHk4xWmlQZc+LCZ/H87tlr6kZlpHqXxH
	 wkRzwpQGCouHiqtr/K/sFjUf9vonlC3qfX1SMlkWqg0YecHMC6bsLGNj8aM980SWvmadB
	 AuLHCnh8BEp9YYJscs+3iBoUuVgzGgqZFD3T0B2a42SAGjA+DbQ/nQXE4kiRSvbZLTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3rq7sgF;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823E3606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 17:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3rq7sgF
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b5f67966adso17140847b3.3
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 09:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094840; x=1797699640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfcGdvs6lUoZ04l367oF3V7Lq1hDGQyaJfQfDgUZFXg=;
        b=f3rq7sgFBa1ExeHJE7rwdl3tUnhoJraakAKZ1kP4D09XUG6AgTgLTWgXrENQ8L+7BC
         HOu6Qmqqm5K3fsgmJ3NdNM+GKXfIiwKn4SS9VJ1u4ZgL/NJtc8zwbuGRYp87Gl4t+3fy
         +nlj/hX2K0yugXI5sL2/4LlPnRyiP+xOzOttzCDKtezkLgHKbXr2psjr69Wz2AWs26Ei
         hfYBNp05bLWThB3Q4597rYdinHtf3A9DG7XSUUjI2zvwaWUnzDMRmT9YgegXoCEvLuyb
         OoGqOgHdpRJtfj8rZfZREaWdddznkutEUN0UTFapdr7RW9d7GM6Hegs/7BPgAuUXtTws
         9eRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094840; x=1797699640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfcGdvs6lUoZ04l367oF3V7Lq1hDGQyaJfQfDgUZFXg=;
        b=2hjd9iWAOVCb4w+Gx+woeCfMH5WEiU9HHUEhOWfYaWHx5/4E7lk1XBE0yH9NIuLWxa
         fG4mcy6FFSCRtHNtFdLl3NgWsaeaI2QQ0MkWz5AMumnTrKygmjt1mW9w6lvQAd5m+L6p
         KcPf0AiBIbVMFAq1r2zFHXtqOSq5RVCeN7D8FdLR5KvvMrm3sArA/gT7Xp/LWdKdaO5B
         +ON6D9g/4tmOeTVx+jIObZ37XtrT/59kG7iaETjaAbeHbPO29hcV+dZTIFZ9KO2Vu4Mu
         51vj1FV0/C3Yx0ot+ITJBNZ2i13sL6KBg9Et/A4UoS9LyyPI4HlKcxnUdlil7/GsBfaK
         K52w==
X-Gm-Message-State: AB4q+uHS8AcCgAUkZ6hNd64m3pXslaJydWAFJSwrfgE7Bjz/nhxeHjSR
	2VN/YlqILZdLs/s6CqSI64rwwxAXvRF6IIBsv/AQ7bDyo5TYmuk/ZYUv
X-Gm-Gg: AZFdTZeIyxQytlZJaB+eD7CIxZ15ypi2PVA07dENyAPmf/jCo8pl6b63e23EfZVA4u7
	ogCjux5deBa97KCqcWtjkEe14nrrmBWFg8S7zsekANYhNruaIVJL/jdnUrmKVmdHszPS7XYUrpu
	Mo6G9VC05VoMYmci4r/lE6cZPpHEtH/mlPGhiM6eGFKC+k/LOR5zJg3HrXKPTL0nFUME45YbMjw
	wtentc4KARaCvdpUL6t1FLYrGpB6cxr3gwzQF+ipZRZ3GBPy+YnBnlwQ4M8X+zwGQqu7M7rymZq
	d2jwfWKSvdWIcLD1PfQy//9mrOWgMdwtZwkAOHkEDAgbRS3ot4v3yoB7l/Bnh54IyMAi2DaVn6y
	0eRFCGeRPll9IWgEwBV7WjawWHX2sXqfAb/AK9uMRTi9yW+qsE7fDaGfabi8m/LrOGsE+mtMs8l
	BSef09j23PvXAak4p28ouNTCAnNyUds/lYNHKedGsR/xjiIjxYlhPxcpzSliDHjELiv5fHhpuld
	/DG0V1bKQH5AaRZeANAhMtMZKRfVBM6vTYPeBcusagKJgIGBa1jmQXpvemiDskUM9uQdZsMB/1n
	XLaTmxoVE2ftrWmPjGR7
X-Received: by 2002:a05:690c:60c3:b0:8b5:f571:765f with SMTP id 00721157ae682-8b7777a05e5mr5674867b3.21.1797094839741;
        Sat, 12 Dec 2026 09:00:39 -0800 (PST)
Received: from WillzDenali.lan ([2600:1702:7a80:3c5e::c81])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm3274897b3.35.2026.12.12.09.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:00:39 -0800 (PST)
From: Brandon Williams <turbine.bmw@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org
Subject: [PATCH] HID: multitouch: Restore touchpad mode on the Surface Pro Flex Keyboard
Date: Sat, 12 Dec 2026 12:00:09 -0500
Message-ID: <20261212170009.60716-1-turbine.bmw@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The attached Surface Pro Flex Keyboard can start reporting relative
motion through its mouse collection while the touchpad is open.
Two-finger scrolling and palm rejection then stop working. Setting
Input Mode (feature report 0x84) to 0 via hidraw on a Surface Pro 11
reproduces the symptoms. The trigger for spontaneous fallback is
unknown.

In mode 3 this touchpad sends precision touchpad reports instead of
mouse reports. Use a mouse report to schedule a worker to reapply
the normal modes, since feature requests can sleep. Restrict this to
the attached Microsoft 045e:0c8d Win 8 touchpad on BUS_HOST. Other
devices may legitimately send mouse reports for a pointing stick.

Rate-limit scheduling to once per second and serialize the worker
with the last close. Drain the work before suspend and removal and
enable it again after restoring the modes on resume.

On the attached keyboard, forcing mode 0 and touching the pad
produced mouse reports followed by precision touchpad reports.
Input Mode read back as 3 without manual intervention.

Claude and Codex helped develop and review the code, write this
message and prepare tests. The requests covered diagnosing the
fallback, limiting recovery to the attached device and reviewing
the workqueue lifetime. A mock harness exercised close, suspend,
resume and removal. Hardware tests used hidraw and manual input.

Signed-off-by: Brandon Williams <turbine.bmw@gmail.com>
---

Notes (flex-tests):
    Tested on a Surface Pro 11 OLED with the Flex Keyboard attached on
    7.3.6-40.2-omarchy. After forcing Input Mode 0 via hidraw, the first
    mouse report (0x02) was followed by a precision touchpad report (0x81)
    24 ms later in a userspace trace. Feature 0x84 read back as mode 3
    and 0x85 remained 0x17. The pad felt normal after recovery.
    
    The earlier prototype logged two recovery attempts during normal use.
    Those logs record the trigger only, without feature readback.
    
    After a separate deep suspend cycle, mode 3 read back on wake. The switch byte
    read 0x14 immediately after wake and 0x17 eight seconds later. The
    existing userspace resume hook was enabled and logged no repair.
    Forcing mode 0 after that settled produced mouse reports followed
    by precision touchpad reports again, with mode 3 and switches 0x17
    confirmed by readback.
    
    On 7.3.8-8.1-omarchy, scrolling, gestures, physical clicks and palm
    rejection worked with the keyboard attached, over Bluetooth after
    detaching it, and again after reattachment. Bluetooth was tested for
    regressions only.
    
    Built the driver object with W=1 on HID for-next and checked patch
    application against the multitouch changes in the haptics v8 series.

 drivers/hid/hid-ids.h        |  1 +
 drivers/hid/hid-multitouch.c | 56 ++++++++++++++++++++++++++++++++++--
 2 files changed, 55 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f84166707..b1468b9ae 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1081,6 +1081,7 @@
 #define USB_DEVICE_ID_MS_TYPE_COVER_2    0x07a9
 #define USB_DEVICE_ID_MS_POWER_COVER     0x07da
 #define USB_DEVICE_ID_MS_SURFACE3_COVER		0x07de
+#define USB_DEVICE_ID_MS_SURFACE_FLEX_TOUCHPAD	0x0c8d
 /*
  * For a description of the Xbox controller models, refer to:
  * https://en.wikipedia.org/wiki/Xbox_Wireless_Controller#Summary
diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index f63d6f655..aaa84ae33 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -188,6 +188,10 @@ struct mt_device {
 
 	struct list_head applications;
 	struct list_head reports;
+
+	bool restore_input_mode;
+	struct work_struct mode_work;
+	unsigned long mode_restore_after;
 };
 
 static void mt_post_parse_default_settings(struct mt_device *td,
@@ -1775,6 +1779,17 @@ static void mt_report(struct hid_device *hid, struct hid_report *report)
 	if (!(hid->claimed & HID_CLAIMED_INPUT))
 		return;
 
+	/*
+	 * The attached Surface Pro Flex touchpad stops sending mouse
+	 * reports in touchpad mode. Other devices may legitimately send
+	 * them for a pointing stick.
+	 */
+	if (td->restore_input_mode && report->application == HID_GD_MOUSE &&
+	    td->inputmode_value == MT_INPUTMODE_TOUCHPAD &&
+	    time_after_eq(jiffies, td->mode_restore_after) &&
+	    schedule_work(&td->mode_work))
+		td->mode_restore_after = jiffies + HZ;
+
 	rdata = mt_find_report_data(td, report);
 	if (rdata && rdata->is_mt_collection)
 		return mt_touch_report(hid, rdata);
@@ -1922,6 +1937,20 @@ static void mt_set_modes(struct hid_device *hdev, enum latency_mode latency,
 	}
 }
 
+static void mt_restore_input_mode(struct work_struct *work)
+{
+	struct mt_device *td = container_of(work, struct mt_device, mode_work);
+	struct hid_device *hdev = td->hdev;
+
+	/* Serialize with the last close. The next open restores the modes. */
+	mutex_lock(&hdev->ll_open_lock);
+	if (hdev->ll_open_count) {
+		hid_dbg(hdev, "restoring touchpad mode after mouse report\n");
+		mt_set_modes(hdev, HID_LATENCY_NORMAL, TOUCHPAD_REPORT_ALL);
+	}
+	mutex_unlock(&hdev->ll_open_lock);
+}
+
 static void mt_post_parse_default_settings(struct mt_device *td,
 					   struct mt_application *app)
 {
@@ -2176,6 +2205,14 @@ static int mt_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		hdev->quirks |= HID_QUIRK_MULTI_INPUT;
 	}
 
+	if (mtclass->name == MT_CLS_WIN_8 && hdev->bus == BUS_HOST &&
+	    hdev->vendor == USB_VENDOR_ID_MICROSOFT &&
+	    hdev->product == USB_DEVICE_ID_MS_SURFACE_FLEX_TOUCHPAD) {
+		td->restore_input_mode = true;
+		td->mode_restore_after = jiffies;
+		INIT_WORK(&td->mode_work, mt_restore_input_mode);
+	}
+
 	timer_setup(&td->release_timer, mt_expired_timeout, 0);
 
 	ret = hid_parse(hdev);
@@ -2214,6 +2251,10 @@ static int mt_suspend(struct hid_device *hdev, pm_message_t state)
 {
 	struct mt_device *td = hid_get_drvdata(hdev);
 
+	/* Drain pending retries before setting the suspend modes. */
+	if (td->restore_input_mode)
+		disable_work_sync(&td->mode_work);
+
 	/* High latency is desirable for power savings during S3/S0ix */
 	if ((td->mtclass.quirks & MT_QUIRK_DISABLE_WAKEUP) ||
 	    !hid_hw_may_wakeup(hdev))
@@ -2224,10 +2265,19 @@ static int mt_suspend(struct hid_device *hdev, pm_message_t state)
 	return 0;
 }
 
+static void mt_resume_modes(struct hid_device *hdev)
+{
+	struct mt_device *td = hid_get_drvdata(hdev);
+
+	mt_set_modes(hdev, HID_LATENCY_NORMAL, TOUCHPAD_REPORT_ALL);
+	if (td->restore_input_mode)
+		enable_work(&td->mode_work);
+}
+
 static int mt_reset_resume(struct hid_device *hdev)
 {
 	mt_release_contacts(hdev);
-	mt_set_modes(hdev, HID_LATENCY_NORMAL, TOUCHPAD_REPORT_ALL);
+	mt_resume_modes(hdev);
 	return 0;
 }
 
@@ -2239,7 +2289,7 @@ static int mt_resume(struct hid_device *hdev)
 
 	hid_hw_idle(hdev, 0, 0, HID_REQ_SET_IDLE);
 
-	mt_set_modes(hdev, HID_LATENCY_NORMAL, TOUCHPAD_REPORT_ALL);
+	mt_resume_modes(hdev);
 
 	return 0;
 }
@@ -2248,6 +2298,8 @@ static void mt_remove(struct hid_device *hdev)
 {
 	struct mt_device *td = hid_get_drvdata(hdev);
 
+	if (td->restore_input_mode)
+		disable_work_sync(&td->mode_work);
 	timer_shutdown_sync(&td->release_timer);
 
 	sysfs_remove_group(&hdev->dev.kobj, &mt_attribute_group);

base-commit: 563171caffa85d56de59fdf2141d41c1087df0a9
